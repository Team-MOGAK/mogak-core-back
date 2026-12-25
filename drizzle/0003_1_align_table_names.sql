-- 0000~0003이 만든 이름을 현재 스키마(Spring 테이블명)에 맞춘다. 데이터는 보존한다.
-- 0004 이후 마이그레이션이 이 이름을 전제한다. 0004 이상이 적용된 DB에서는 실행되지 않는다.
ALTER TABLE "auth_sessions" DROP CONSTRAINT "auth_sessions_user_id_users_id_fk";
--> statement-breakpoint
ALTER TABLE "social_accounts" DROP CONSTRAINT "social_accounts_user_id_users_id_fk";
--> statement-breakpoint
ALTER TABLE "user_consents" DROP CONSTRAINT "user_consents_user_id_users_id_fk";
--> statement-breakpoint
ALTER TABLE "user_consents" DROP CONSTRAINT "user_consents_consent_item_id_consent_items_id_fk";
--> statement-breakpoint
ALTER TABLE "users" DROP CONSTRAINT "users_job_id_jobs_id_fk";
--> statement-breakpoint
ALTER TABLE "users" DROP CONSTRAINT "users_address_id_addresses_id_fk";
--> statement-breakpoint
ALTER TABLE "jogak_executions" DROP CONSTRAINT "jogak_executions_jogak_id_jogaks_id_fk";
--> statement-breakpoint
ALTER TABLE "jogak_schedule_weekdays" DROP CONSTRAINT "jogak_schedule_weekdays_schedule_id_jogak_schedules_id_fk";
--> statement-breakpoint
ALTER TABLE "jogak_schedules" DROP CONSTRAINT "jogak_schedules_jogak_id_jogaks_id_fk";
--> statement-breakpoint
ALTER TABLE "jogaks" DROP CONSTRAINT "jogaks_mogak_id_mogaks_id_fk";
--> statement-breakpoint
ALTER TABLE "modarats" DROP CONSTRAINT "modarats_user_id_users_id_fk";
--> statement-breakpoint
ALTER TABLE "mogaks" DROP CONSTRAINT "mogaks_modarat_id_modarats_id_fk";
--> statement-breakpoint
ALTER TABLE "mogaks" DROP CONSTRAINT "mogaks_category_id_mogak_categories_id_fk";
--> statement-breakpoint
ALTER TABLE "post_comments" DROP CONSTRAINT "post_comments_post_id_posts_id_fk";
--> statement-breakpoint
ALTER TABLE "post_comments" DROP CONSTRAINT "post_comments_author_id_users_id_fk";
--> statement-breakpoint
ALTER TABLE "post_images" DROP CONSTRAINT "post_images_post_id_posts_id_fk";
--> statement-breakpoint
ALTER TABLE "post_likes" DROP CONSTRAINT "post_likes_post_id_posts_id_fk";
--> statement-breakpoint
ALTER TABLE "post_likes" DROP CONSTRAINT "post_likes_user_id_users_id_fk";
--> statement-breakpoint
ALTER TABLE "posts" DROP CONSTRAINT "posts_jogak_execution_id_jogak_executions_id_fk";
--> statement-breakpoint
ALTER TABLE "posts" DROP CONSTRAINT "posts_author_id_users_id_fk";
--> statement-breakpoint
ALTER TABLE "follows" DROP CONSTRAINT "follows_follower_id_users_id_fk";
--> statement-breakpoint
ALTER TABLE "follows" DROP CONSTRAINT "follows_following_id_users_id_fk";
--> statement-breakpoint
ALTER TABLE "addresses" RENAME TO "address";
--> statement-breakpoint
ALTER TABLE "address" RENAME COLUMN "id" TO "address_id";
--> statement-breakpoint
ALTER TABLE "address" RENAME CONSTRAINT "addresses_pkey" TO "address_pkey";
--> statement-breakpoint
ALTER SEQUENCE "addresses_id_seq" RENAME TO "address_address_id_seq";
--> statement-breakpoint
ALTER TABLE "consent_items" RENAME TO "consent_item";
--> statement-breakpoint
ALTER TABLE "consent_item" RENAME COLUMN "id" TO "consent_item_id";
--> statement-breakpoint
ALTER TABLE "consent_item" RENAME CONSTRAINT "consent_items_pkey" TO "consent_item_pkey";
--> statement-breakpoint
ALTER SEQUENCE "consent_items_id_seq" RENAME TO "consent_item_consent_item_id_seq";
--> statement-breakpoint
ALTER TABLE "jobs" RENAME TO "job";
--> statement-breakpoint
ALTER TABLE "job" RENAME COLUMN "id" TO "job_id";
--> statement-breakpoint
ALTER TABLE "job" RENAME CONSTRAINT "jobs_pkey" TO "job_pkey";
--> statement-breakpoint
ALTER SEQUENCE "jobs_id_seq" RENAME TO "job_job_id_seq";
--> statement-breakpoint
ALTER TABLE "social_accounts" RENAME TO "social_account";
--> statement-breakpoint
ALTER TABLE "social_account" RENAME COLUMN "id" TO "social_account_id";
--> statement-breakpoint
ALTER TABLE "social_account" RENAME CONSTRAINT "social_accounts_pkey" TO "social_account_pkey";
--> statement-breakpoint
ALTER SEQUENCE "social_accounts_id_seq" RENAME TO "social_account_social_account_id_seq";
--> statement-breakpoint
ALTER TABLE "user_consents" RENAME TO "user_consent";
--> statement-breakpoint
ALTER TABLE "user_consent" RENAME COLUMN "id" TO "user_consent_id";
--> statement-breakpoint
ALTER TABLE "user_consent" RENAME CONSTRAINT "user_consents_pkey" TO "user_consent_pkey";
--> statement-breakpoint
ALTER SEQUENCE "user_consents_id_seq" RENAME TO "user_consent_user_consent_id_seq";
--> statement-breakpoint
ALTER TABLE "users" RENAME COLUMN "id" TO "user_id";
--> statement-breakpoint
ALTER TABLE "users" RENAME COLUMN "profile_image_key" TO "profile_img_url";
--> statement-breakpoint
ALTER SEQUENCE "users_id_seq" RENAME TO "users_user_id_seq";
--> statement-breakpoint
ALTER TABLE "jogak_executions" RENAME TO "daily_jogak";
--> statement-breakpoint
ALTER TABLE "daily_jogak" RENAME COLUMN "id" TO "daily_jogak_id";
--> statement-breakpoint
ALTER TABLE "daily_jogak" RENAME COLUMN "scheduled_date" TO "target_date";
--> statement-breakpoint
ALTER TABLE "daily_jogak" RENAME COLUMN "jogak_title_snapshot" TO "title";
--> statement-breakpoint
ALTER TABLE "daily_jogak" RENAME CONSTRAINT "jogak_executions_pkey" TO "daily_jogak_pkey";
--> statement-breakpoint
ALTER SEQUENCE "jogak_executions_id_seq" RENAME TO "daily_jogak_daily_jogak_id_seq";
--> statement-breakpoint
ALTER TABLE "jogaks" RENAME TO "jogak";
--> statement-breakpoint
ALTER TABLE "jogak" RENAME COLUMN "id" TO "jogak_id";
--> statement-breakpoint
ALTER TABLE "jogak" RENAME CONSTRAINT "jogaks_pkey" TO "jogak_pkey";
--> statement-breakpoint
ALTER SEQUENCE "jogaks_id_seq" RENAME TO "jogak_jogak_id_seq";
--> statement-breakpoint
ALTER TABLE "modarats" RENAME TO "modarat";
--> statement-breakpoint
ALTER TABLE "modarat" RENAME COLUMN "id" TO "modarat_id";
--> statement-breakpoint
ALTER TABLE "modarat" RENAME CONSTRAINT "modarats_pkey" TO "modarat_pkey";
--> statement-breakpoint
ALTER SEQUENCE "modarats_id_seq" RENAME TO "modarat_modarat_id_seq";
--> statement-breakpoint
ALTER TABLE "mogaks" RENAME TO "mogak";
--> statement-breakpoint
ALTER TABLE "mogak" RENAME COLUMN "id" TO "mogak_id";
--> statement-breakpoint
ALTER TABLE "mogak" RENAME COLUMN "category_id" TO "big_category";
--> statement-breakpoint
ALTER TABLE "mogak" RENAME COLUMN "custom_category_name" TO "small_category";
--> statement-breakpoint
ALTER TABLE "mogak" RENAME CONSTRAINT "mogaks_pkey" TO "mogak_pkey";
--> statement-breakpoint
ALTER SEQUENCE "mogaks_id_seq" RENAME TO "mogak_mogak_id_seq";
--> statement-breakpoint
ALTER TABLE "posts" RENAME TO "post";
--> statement-breakpoint
ALTER TABLE "post" RENAME COLUMN "id" TO "post_id";
--> statement-breakpoint
ALTER TABLE "post" RENAME COLUMN "jogak_execution_id" TO "daily_jogak_id";
--> statement-breakpoint
ALTER TABLE "post" RENAME COLUMN "author_id" TO "user_id";
--> statement-breakpoint
ALTER TABLE "post" RENAME CONSTRAINT "posts_pkey" TO "post_pkey";
--> statement-breakpoint
ALTER SEQUENCE "posts_id_seq" RENAME TO "post_post_id_seq";
--> statement-breakpoint
ALTER TABLE "post_comments" RENAME TO "post_comment";
--> statement-breakpoint
ALTER TABLE "post_comment" RENAME COLUMN "id" TO "comment_id";
--> statement-breakpoint
ALTER TABLE "post_comment" RENAME COLUMN "author_id" TO "user_id";
--> statement-breakpoint
ALTER TABLE "post_comment" RENAME CONSTRAINT "post_comments_pkey" TO "post_comment_pkey";
--> statement-breakpoint
ALTER SEQUENCE "post_comments_id_seq" RENAME TO "post_comment_comment_id_seq";
--> statement-breakpoint
ALTER TABLE "post_images" RENAME TO "post_img";
--> statement-breakpoint
ALTER TABLE "post_img" RENAME COLUMN "id" TO "post_img_id";
--> statement-breakpoint
ALTER TABLE "post_img" RENAME COLUMN "storage_key" TO "img_url";
--> statement-breakpoint
ALTER TABLE "post_img" RENAME CONSTRAINT "post_images_pkey" TO "post_img_pkey";
--> statement-breakpoint
ALTER SEQUENCE "post_images_id_seq" RENAME TO "post_img_post_img_id_seq";
--> statement-breakpoint
ALTER TABLE "post_likes" RENAME TO "post_like";
--> statement-breakpoint
ALTER TABLE "post_like" RENAME COLUMN "id" TO "like_id";
--> statement-breakpoint
ALTER TABLE "post_like" RENAME CONSTRAINT "post_likes_pkey" TO "post_like_pkey";
--> statement-breakpoint
ALTER SEQUENCE "post_likes_id_seq" RENAME TO "post_like_like_id_seq";
--> statement-breakpoint
ALTER TABLE "follows" RENAME TO "follow";
--> statement-breakpoint
ALTER TABLE "follow" RENAME COLUMN "id" TO "follow_id";
--> statement-breakpoint
ALTER TABLE "follow" RENAME COLUMN "follower_id" TO "from_id";
--> statement-breakpoint
ALTER TABLE "follow" RENAME COLUMN "following_id" TO "to_id";
--> statement-breakpoint
ALTER TABLE "follow" RENAME CONSTRAINT "follows_pkey" TO "follow_pkey";
--> statement-breakpoint
ALTER SEQUENCE "follows_id_seq" RENAME TO "follow_follow_id_seq";
--> statement-breakpoint
ALTER TABLE "consent_item" RENAME CONSTRAINT "consent_items_code_unique" TO "uq_consent_item_code";
--> statement-breakpoint
ALTER TABLE "social_account" RENAME CONSTRAINT "social_accounts_provider_user_unique" TO "uq_social_account_provider_user";
--> statement-breakpoint
ALTER TABLE "social_account" RENAME CONSTRAINT "social_accounts_user_provider_unique" TO "uq_social_account_user_provider";
--> statement-breakpoint
ALTER TABLE "user_consent" RENAME CONSTRAINT "user_consents_user_item_unique" TO "uq_user_consent_user_item";
--> statement-breakpoint
ALTER TABLE "daily_jogak" RENAME CONSTRAINT "jogak_executions_jogak_scheduled_date_unique" TO "uq_daily_jogak_jogak_target";
--> statement-breakpoint
ALTER TABLE "post" RENAME CONSTRAINT "posts_jogak_execution_id_unique" TO "uq_post_daily_jogak";
--> statement-breakpoint
ALTER TABLE "post_like" RENAME CONSTRAINT "post_likes_post_user_unique" TO "uq_post_like_post_user";
--> statement-breakpoint
ALTER TABLE "follow" RENAME CONSTRAINT "follows_follower_following_unique" TO "uq_follow_from_to";
--> statement-breakpoint
ALTER TABLE "address" ALTER COLUMN "address_id" SET DATA TYPE integer;
--> statement-breakpoint
ALTER TABLE "job" ALTER COLUMN "job_id" SET DATA TYPE integer;
--> statement-breakpoint
ALTER TABLE "users" ALTER COLUMN "address_id" SET DATA TYPE integer;
--> statement-breakpoint
ALTER TABLE "users" ALTER COLUMN "job_id" SET DATA TYPE integer;
--> statement-breakpoint
ALTER TABLE "mogak" ALTER COLUMN "big_category" SET DATA TYPE integer;
--> statement-breakpoint
ALTER TABLE "auth_sessions" ALTER COLUMN "id" DROP DEFAULT;
--> statement-breakpoint
ALTER TABLE "auth_sessions" ADD CONSTRAINT "auth_sessions_user_id_users_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("user_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "social_account" ADD CONSTRAINT "social_account_user_id_users_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("user_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "user_consent" ADD CONSTRAINT "user_consent_user_id_users_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("user_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "user_consent" ADD CONSTRAINT "user_consent_consent_item_id_consent_item_consent_item_id_fk" FOREIGN KEY ("consent_item_id") REFERENCES "public"."consent_item"("consent_item_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "users" ADD CONSTRAINT "users_job_id_job_job_id_fk" FOREIGN KEY ("job_id") REFERENCES "public"."job"("job_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "users" ADD CONSTRAINT "users_address_id_address_address_id_fk" FOREIGN KEY ("address_id") REFERENCES "public"."address"("address_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "modarat" ADD CONSTRAINT "modarat_user_id_users_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("user_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "mogak" ADD CONSTRAINT "mogak_modarat_id_modarat_modarat_id_fk" FOREIGN KEY ("modarat_id") REFERENCES "public"."modarat"("modarat_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "mogak" ADD CONSTRAINT "mogak_big_category_mogak_categories_id_fk" FOREIGN KEY ("big_category") REFERENCES "public"."mogak_categories"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "jogak" ADD CONSTRAINT "jogak_mogak_id_mogak_mogak_id_fk" FOREIGN KEY ("mogak_id") REFERENCES "public"."mogak"("mogak_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "jogak_schedules" ADD CONSTRAINT "jogak_schedules_jogak_id_jogak_jogak_id_fk" FOREIGN KEY ("jogak_id") REFERENCES "public"."jogak"("jogak_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "jogak_schedule_weekdays" ADD CONSTRAINT "jogak_schedule_weekdays_schedule_id_jogak_schedules_id_fk" FOREIGN KEY ("schedule_id") REFERENCES "public"."jogak_schedules"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "daily_jogak" ADD CONSTRAINT "daily_jogak_jogak_id_jogak_jogak_id_fk" FOREIGN KEY ("jogak_id") REFERENCES "public"."jogak"("jogak_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "post" ADD CONSTRAINT "post_user_id_users_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("user_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "post_comment" ADD CONSTRAINT "post_comment_post_id_post_post_id_fk" FOREIGN KEY ("post_id") REFERENCES "public"."post"("post_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "post_comment" ADD CONSTRAINT "post_comment_user_id_users_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("user_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "post_img" ADD CONSTRAINT "post_img_post_id_post_post_id_fk" FOREIGN KEY ("post_id") REFERENCES "public"."post"("post_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "post_like" ADD CONSTRAINT "post_like_post_id_post_post_id_fk" FOREIGN KEY ("post_id") REFERENCES "public"."post"("post_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "post_like" ADD CONSTRAINT "post_like_user_id_users_user_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("user_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "follow" ADD CONSTRAINT "follow_from_id_users_user_id_fk" FOREIGN KEY ("from_id") REFERENCES "public"."users"("user_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
ALTER TABLE "follow" ADD CONSTRAINT "follow_to_id_users_user_id_fk" FOREIGN KEY ("to_id") REFERENCES "public"."users"("user_id") ON DELETE NO ACTION ON UPDATE NO ACTION;
--> statement-breakpoint
CREATE INDEX "idx_auth_sessions_expires_at" ON "auth_sessions" USING btree ("expires_at");
