import { createHash, randomUUID } from 'node:crypto';
import { TextEncoder } from 'node:util';

import { SignJWT } from 'jose';
import { Pool } from 'pg';

const OWNED_POSTS = 'SELECT post_id FROM post WHERE user_id = ANY($1::bigint[])';
const OWNED_MODARATS = 'SELECT modarat_id FROM modarat WHERE user_id = ANY($1::bigint[])';
const OWNED_MOGAKS = `SELECT mogak_id FROM mogak WHERE modarat_id IN (${OWNED_MODARATS})`;
const OWNED_JOGAKS = `SELECT jogak_id FROM jogak WHERE mogak_id IN (${OWNED_MOGAKS})`;
const OWNED_SCHEDULES = `SELECT id FROM jogak_schedules WHERE jogak_id IN (${OWNED_JOGAKS})`;

/** FK가 삭제를 전파하지 않으므로 자식 테이블부터 지운다. */
const DELETE_USER_STATEMENTS = [
  `DELETE FROM post_like WHERE user_id = ANY($1::bigint[]) OR post_id IN (${OWNED_POSTS})`,
  `DELETE FROM post_comment WHERE user_id = ANY($1::bigint[]) OR post_id IN (${OWNED_POSTS})`,
  `DELETE FROM post_img WHERE post_id IN (${OWNED_POSTS})`,
  'DELETE FROM post WHERE user_id = ANY($1::bigint[])',
  `DELETE FROM jogak_schedule_weekdays WHERE schedule_id IN (${OWNED_SCHEDULES})`,
  `DELETE FROM jogak_schedules WHERE jogak_id IN (${OWNED_JOGAKS})`,
  `DELETE FROM daily_jogak WHERE jogak_id IN (${OWNED_JOGAKS})`,
  `DELETE FROM jogak WHERE mogak_id IN (${OWNED_MOGAKS})`,
  `DELETE FROM mogak WHERE modarat_id IN (${OWNED_MODARATS})`,
  'DELETE FROM modarat WHERE user_id = ANY($1::bigint[])',
  'DELETE FROM follow WHERE from_id = ANY($1::bigint[]) OR to_id = ANY($1::bigint[])',
  'DELETE FROM social_account WHERE user_id = ANY($1::bigint[])',
  'DELETE FROM user_consent WHERE user_id = ANY($1::bigint[])',
  'DELETE FROM auth_sessions WHERE user_id = ANY($1::bigint[])',
  'DELETE FROM users WHERE user_id = ANY($1::bigint[])',
];

export async function createLocalApiFixture({
  databaseUrl,
  jwtSecret,
  poolFactory = (options) => new Pool(options),
  randomId = randomUUID,
}) {
  const pool = poolFactory({ connectionString: databaseUrl });
  const suffix = randomId().replaceAll('-', '');
  const userIds = [];

  try {
    const ownerId = await createUser(
      pool,
      `local-api-owner-${suffix}`,
      `local-api-owner-${suffix}`,
    );
    userIds.push(ownerId);
    const targetNickname = `local-api-target-${suffix.slice(0, 12)}`;
    const targetId = await createUser(pool, `local-api-target-${suffix}`, targetNickname);
    userIds.push(targetId);

    const sessionId = randomId();
    await pool.query(
      `INSERT INTO auth_sessions (id, user_id, refresh_token_hash, expires_at)
       VALUES ($1, $2, $3, $4)`,
      [
        sessionId,
        ownerId,
        createHash('sha256').update(`local-api-fixture:${suffix}`).digest('hex'),
        new Date(Date.now() + 31 * 24 * 60 * 60 * 1000),
      ],
    );

    const accessToken = await new SignJWT({
      id: ownerId,
      role: 'USER',
      token_type: 'access',
      sid: sessionId,
    })
      .setProtectedHeader({ alg: 'HS256' })
      .setSubject(String(ownerId))
      .setIssuedAt()
      .setExpirationTime('15m')
      .sign(new TextEncoder().encode(jwtSecret));

    let cleaned = false;
    return {
      accessToken,
      targetNickname,
      async cleanup() {
        if (cleaned) return;
        cleaned = true;
        try {
          await deleteUsers(pool, userIds);
        } finally {
          await pool.end();
        }
      },
    };
  } catch (error) {
    try {
      if (userIds.length > 0) {
        await deleteUsers(pool, userIds);
      }
    } finally {
      await pool.end();
    }
    throw error;
  }
}

async function deleteUsers(pool, userIds) {
  for (const statement of DELETE_USER_STATEMENTS) {
    await pool.query(statement, [userIds]);
  }
}

async function createUser(pool, emailPrefix, nickname) {
  const result = await pool.query(
    `INSERT INTO users (email, nickname, role)
     VALUES ($1, $2, 'USER')
     RETURNING user_id`,
    [`${emailPrefix}@mogak.test`, nickname],
  );
  const id = Number(result.rows[0]?.user_id);
  if (!Number.isSafeInteger(id) || id <= 0) {
    throw new Error('로컬 API 검증 사용자 생성 결과에 유효한 ID가 없습니다.');
  }
  return id;
}
