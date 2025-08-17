# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.0].define(version: 2025_08_05_092741) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_stat_statements"
  enable_extension "plpgsql"

  create_table "access_and_use_agreements", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.boolean "signed", default: false, null: false
    t.string "signature"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_access_and_use_agreements_on_user_id"
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", precision: nil, null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.bigint "byte_size", null: false
    t.string "checksum", null: false
    t.datetime "created_at", precision: nil, null: false
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "attachments", force: :cascade do |t|
    t.bigint "school_id"
    t.bigint "user_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["school_id"], name: "index_attachments_on_school_id"
    t.index ["user_id"], name: "index_attachments_on_user_id"
  end

  create_table "badge_assignments", force: :cascade do |t|
    t.bigint "session_id"
    t.bigint "badge_id"
    t.string "status", default: "", null: false
    t.bigint "approver_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "badge_plan_id"
    t.integer "ref_id"
    t.datetime "status_changed_at", precision: nil
    t.datetime "submitted_at", precision: nil
    t.datetime "archived_at", precision: nil
    t.bigint "plan_template_level_id"
    t.bigint "placeholder_category_id"
    t.string "status_in_plan_template", default: "", null: false
    t.index ["approver_id"], name: "index_badge_assignments_on_approver_id"
    t.index ["badge_id"], name: "index_badge_assignments_on_badge_id"
    t.index ["badge_plan_id", "badge_id"], name: "index_badge_assignments_on_badge_plan_id_and_badge_id", unique: true
    t.index ["badge_plan_id", "status"], name: "index_badge_assignments_on_plan_and_status"
    t.index ["badge_plan_id"], name: "index_badge_assignments_on_badge_plan_id"
    t.index ["placeholder_category_id"], name: "index_badge_assignments_on_placeholder_category_id"
    t.index ["plan_template_level_id"], name: "index_badge_assignments_on_plan_template_level_id"
    t.index ["session_id"], name: "index_badge_assignments_on_session_id"
  end

  create_table "badge_plans", force: :cascade do |t|
    t.bigint "plan_template_id"
    t.bigint "user_id"
    t.bigint "start_year_id"
    t.integer "number_of_years", default: 0, null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "ref_id"
    t.string "status", default: "", null: false
    t.datetime "status_changed_at", precision: nil
    t.string "default_view", default: "", null: false
    t.index ["plan_template_id", "user_id"], name: "index_badge_plans_on_plan_template_id_and_user_id", unique: true
    t.index ["plan_template_id"], name: "index_badge_plans_on_plan_template_id"
    t.index ["start_year_id"], name: "index_badge_plans_on_start_year_id"
    t.index ["user_id"], name: "index_badge_plans_on_user_id"
  end

  create_table "badge_submissions", force: :cascade do |t|
    t.text "content", default: "", null: false
    t.text "legacy_link", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "badge_assignment_id"
    t.index ["badge_assignment_id"], name: "index_badge_submissions_on_badge_assignment_id", unique: true
  end

  create_table "badge_tasks", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.text "description", default: "", null: false
    t.string "deadline_type", default: "", null: false
    t.text "points_instructions", default: "", null: false
    t.integer "points_target"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "position"
    t.bigint "milestone_id"
    t.integer "ref_id"
    t.index ["milestone_id"], name: "index_badge_tasks_on_milestone_id"
  end

  create_table "badges", force: :cascade do |t|
    t.bigint "category_id"
    t.string "name", default: "", null: false
    t.string "random_id", default: "", null: false
    t.text "description", default: "", null: false
    t.bigint "creator_id"
    t.text "requirements", default: "", null: false
    t.text "approval_process", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "studio_id"
    t.integer "ref_id"
    t.string "status", default: "", null: false
    t.datetime "status_changed_at", precision: nil
    t.text "guide_notes", default: "", null: false
    t.bigint "clone_source_id"
    t.integer "number_of_peer_approvals_required", default: 0, null: false
    t.boolean "is_rateable", default: false, null: false
    t.boolean "can_have_submission_content", default: true, null: false
    t.string "delivery_days", default: [], array: true
    t.datetime "launch_auto_schedule_start_date"
    t.datetime "challenge_auto_schedule_start_date"
    t.datetime "close_auto_schedule_start_date"
    t.index ["category_id"], name: "index_badges_on_category_id"
    t.index ["clone_source_id"], name: "index_badges_on_clone_source_id"
    t.index ["creator_id"], name: "index_badges_on_creator_id"
    t.index ["random_id"], name: "index_badges_on_random_id", unique: true
    t.index ["studio_id"], name: "index_badges_on_studio_id"
  end

  create_table "bug_reports", force: :cascade do |t|
    t.text "description"
    t.string "bug_type"
    t.string "url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.string "reporter_name"
    t.string "reporter_email", default: "", null: false
    t.index ["user_id"], name: "index_bug_reports_on_user_id"
  end

  create_table "calendars", force: :cascade do |t|
    t.bigint "studio_id"
    t.date "start_date"
    t.string "random_id", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.datetime "archived_at", precision: nil
    t.integer "ref_id"
    t.index ["random_id"], name: "index_calendars_on_random_id", unique: true
    t.index ["studio_id"], name: "index_calendars_on_studio_id"
  end

  create_table "cash_appeals", force: :cascade do |t|
    t.bigint "cash_transaction_id"
    t.bigint "user_id"
    t.bigint "reviewer_id"
    t.text "comment", default: "", null: false
    t.string "status", default: "", null: false
    t.datetime "status_changed_at", precision: nil
    t.string "random_id", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.text "review_comment", default: "", null: false
    t.index ["cash_transaction_id"], name: "index_cash_appeals_on_cash_transaction_id", unique: true
    t.index ["reviewer_id"], name: "index_cash_appeals_on_reviewer_id"
    t.index ["user_id"], name: "index_cash_appeals_on_user_id"
  end

  create_table "cash_balances", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "studio_id"
    t.integer "amount", default: 0, null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["studio_id", "user_id"], name: "index_cash_balances_on_studio_id_and_user_id", unique: true
    t.index ["studio_id"], name: "index_cash_balances_on_studio_id"
    t.index ["user_id"], name: "index_cash_balances_on_user_id"
  end

  create_table "cash_resets", force: :cascade do |t|
    t.bigint "studio_id"
    t.bigint "resetter_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "max"
    t.integer "min"
    t.index ["resetter_id"], name: "index_cash_resets_on_resetter_id"
    t.index ["studio_id"], name: "index_cash_resets_on_studio_id"
  end

  create_table "cash_transaction_reasons", force: :cascade do |t|
    t.string "description", default: "", null: false
    t.bigint "studio_id"
    t.string "random_id", default: "", null: false
    t.string "status", default: "", null: false
    t.datetime "status_changed_at", precision: nil
    t.string "occasion", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.boolean "is_reportable", default: false, null: false
    t.boolean "is_council_only", default: false, null: false
    t.index ["random_id"], name: "index_cash_transaction_reasons_on_random_id", unique: true
    t.index ["studio_id"], name: "index_cash_transaction_reasons_on_studio_id"
  end

  create_table "cash_transactions", force: :cascade do |t|
    t.integer "amount", default: 0, null: false
    t.bigint "to_id"
    t.bigint "from_id"
    t.bigint "for_id"
    t.bigint "studio_id"
    t.string "occasion", default: "", null: false
    t.string "status", default: "", null: false
    t.datetime "status_changed_at", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "cash_reset_id"
    t.text "comment", default: "", null: false
    t.datetime "undone_at", precision: nil
    t.bigint "undoer_id"
    t.index ["cash_reset_id"], name: "index_cash_transactions_on_cash_reset_id"
    t.index ["for_id"], name: "index_cash_transactions_on_for_id"
    t.index ["from_id"], name: "index_cash_transactions_on_from_id"
    t.index ["studio_id"], name: "index_cash_transactions_on_studio_id"
    t.index ["to_id"], name: "index_cash_transactions_on_to_id"
    t.index ["undoer_id"], name: "index_cash_transactions_on_undoer_id"
  end

  create_table "categories", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.string "random_id", default: "", null: false
    t.bigint "studio_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.datetime "archived_at", precision: nil
    t.integer "ref_id"
    t.bigint "clone_source_id"
    t.index ["random_id"], name: "index_categories_on_random_id", unique: true
    t.index ["studio_id"], name: "index_categories_on_studio_id"
  end

  create_table "challenge_assignments", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "challenge_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["challenge_id"], name: "index_challenge_assignments_on_challenge_id"
    t.index ["user_id"], name: "index_challenge_assignments_on_user_id"
  end

  create_table "challenges", force: :cascade do |t|
    t.bigint "creator_id"
    t.datetime "due_date", precision: nil
    t.integer "clone_source_id"
    t.string "random_id", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "challengeable_type"
    t.bigint "challengeable_id"
    t.bigint "studio_id"
    t.bigint "school_id"
    t.string "status", default: "", null: false
    t.datetime "status_changed_at", precision: nil
    t.string "parent_type"
    t.bigint "parent_id"
    t.integer "ref_id"
    t.boolean "required", default: false, null: false
    t.boolean "can_have_custom_due_dates", default: false, null: false
    t.integer "submissions_count", default: 0, null: false
    t.text "guide_notes", default: "", null: false
    t.boolean "can_have_points_claimed", default: true, null: false
    t.boolean "has_soft_deadline", default: false, null: false
    t.text "mentor_notes", default: "", null: false
    t.boolean "has_peer_approvals", default: false, null: false
    t.integer "number_of_peer_approvals_required", default: 0, null: false
    t.boolean "is_rateable", default: false, null: false
    t.string "quick_link", default: "", null: false
    t.boolean "can_have_submission_content", default: true, null: false
    t.integer "scheduled_day"
    t.index ["challengeable_type", "challengeable_id"], name: "index_challenges_on_challengeable_type_and_challengeable_id"
    t.index ["challengeable_type", "creator_id"], name: "index_challenges_on_type_and_creator"
    t.index ["challengeable_type", "status"], name: "index_challenges_on_type_and_status"
    t.index ["creator_id"], name: "index_challenges_on_creator_id"
    t.index ["due_date", "status"], name: "index_challenges_on_due_date_and_status"
    t.index ["parent_id", "challengeable_type"], name: "index_challenges_on_parent_and_type"
    t.index ["parent_type", "parent_id"], name: "index_challenges_on_parent_type_and_parent_id"
    t.index ["random_id"], name: "index_challenges_on_random_id", unique: true
    t.index ["school_id"], name: "index_challenges_on_school_id"
    t.index ["studio_id", "challengeable_type", "due_date"], name: "index_challenges_on_studio_type_due_date"
    t.index ["studio_id", "due_date"], name: "index_challenges_on_studio_and_due_date"
    t.index ["studio_id", "required"], name: "index_challenges_on_studio_and_required"
    t.index ["studio_id", "status"], name: "index_challenges_on_studio_and_status"
    t.index ["studio_id"], name: "index_challenges_on_studio_id"
  end

  create_table "closes", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.text "description", default: "", null: false
    t.bigint "category_id"
    t.bigint "milestone_id"
    t.integer "ref_id"
    t.integer "position"
    t.string "can_be_completed_by", default: "", null: false
    t.integer "points_target"
    t.text "points_instructions", default: "", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "comments", force: :cascade do |t|
    t.bigint "user_id"
    t.string "commentable_type"
    t.bigint "commentable_id"
    t.text "content", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "status", default: "", null: false
    t.datetime "status_changed_at", precision: nil
    t.string "random_id", default: "", null: false
    t.bigint "host_id"
    t.index ["commentable_type", "commentable_id"], name: "index_comments_on_commentable_type_and_commentable_id"
    t.index ["host_id"], name: "index_comments_on_host_id"
    t.index ["random_id"], name: "index_comments_on_random_id", unique: true
    t.index ["user_id"], name: "index_comments_on_user_id"
  end

  create_table "council_memberships", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "studio_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["studio_id"], name: "index_council_memberships_on_studio_id"
    t.index ["user_id"], name: "index_council_memberships_on_user_id"
  end

  create_table "custom_due_dates", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "challenge_id"
    t.datetime "due_date", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "ref_id"
    t.index ["challenge_id"], name: "index_custom_due_dates_on_challenge_id"
    t.index ["user_id", "challenge_id"], name: "index_custom_due_dates_on_user_id_and_challenge_id", unique: true
    t.index ["user_id"], name: "index_custom_due_dates_on_user_id"
  end

  create_table "delayed_jobs", force: :cascade do |t|
    t.integer "priority", default: 0, null: false
    t.integer "attempts", default: 0, null: false
    t.text "handler", null: false
    t.text "last_error"
    t.datetime "run_at", precision: nil
    t.datetime "locked_at", precision: nil
    t.datetime "failed_at", precision: nil
    t.string "locked_by"
    t.string "queue"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["priority", "run_at"], name: "delayed_jobs_priority"
  end

  create_table "donut_points", force: :cascade do |t|
    t.bigint "user_id"
    t.float "position_x"
    t.float "position_y"
    t.string "zone", default: "", null: false
    t.text "content", default: "", null: false
    t.datetime "archived_at", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "ref_id"
    t.bigint "challenge_id"
    t.index ["challenge_id"], name: "index_donut_points_on_challenge_id"
    t.index ["user_id"], name: "index_donut_points_on_user_id"
  end

  create_table "flipper_features", force: :cascade do |t|
    t.string "key", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_flipper_features_on_key", unique: true
  end

  create_table "flipper_gates", force: :cascade do |t|
    t.string "feature_key", null: false
    t.string "key", null: false
    t.text "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["feature_key", "key", "value"], name: "index_flipper_gates_on_feature_key_and_key_and_value", unique: true
  end

  create_table "general_settings", force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "launches", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.text "description", default: "", null: false
    t.bigint "category_id"
    t.bigint "milestone_id"
    t.integer "ref_id"
    t.integer "position"
    t.string "can_be_completed_by", default: "", null: false
    t.integer "points_target"
    t.text "points_instructions", default: "", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "launches_tags", id: false, force: :cascade do |t|
    t.bigint "launch_id", null: false
    t.bigint "tag_id", null: false
    t.index ["launch_id"], name: "index_launches_tags_on_launch_id"
    t.index ["tag_id"], name: "index_launches_tags_on_tag_id"
  end

  create_table "mentor_category_hidings", force: :cascade do |t|
    t.bigint "category_id"
    t.bigint "studio_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["category_id"], name: "index_mentor_category_hidings_on_category_id"
    t.index ["studio_id"], name: "index_mentor_category_hidings_on_studio_id"
  end

  create_table "mentor_invites", force: :cascade do |t|
    t.bigint "user_id"
    t.string "mentor_email", default: "", null: false
    t.string "status", default: "", null: false
    t.text "content", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "nickname", default: "", null: false
    t.text "covenant_content", default: "", null: false
    t.string "first_name", default: "", null: false
    t.string "last_name", default: "", null: false
    t.string "random_id", default: "", null: false
    t.bigint "studio_id"
    t.text "welcome_message", default: "", null: false
    t.index ["random_id"], name: "index_mentor_invites_on_random_id", unique: true
    t.index ["studio_id"], name: "index_mentor_invites_on_studio_id"
    t.index ["user_id"], name: "index_mentor_invites_on_user_id"
  end

  create_table "mentor_message_tasks", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.text "description", default: "", null: false
    t.text "points_instructions", default: "", null: false
    t.integer "points_target"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "message_title", default: "", null: false
  end

  create_table "mentorships", force: :cascade do |t|
    t.bigint "mentor_id"
    t.bigint "mentee_id"
    t.string "status", default: "", null: false
    t.string "random_id", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "invite_id"
    t.bigint "studio_id"
    t.index ["invite_id"], name: "index_mentorships_on_invite_id", unique: true
    t.index ["mentee_id"], name: "index_mentorships_on_mentee_id"
    t.index ["mentor_id", "mentee_id"], name: "index_mentorships_on_mentor_id_and_mentee_id", unique: true
    t.index ["mentor_id"], name: "index_mentorships_on_mentor_id"
    t.index ["random_id"], name: "index_mentorships_on_random_id", unique: true
    t.index ["studio_id"], name: "index_mentorships_on_studio_id"
  end

  create_table "messages", force: :cascade do |t|
    t.string "random_id", default: "", null: false
    t.string "title", default: "", null: false
    t.text "content", default: "", null: false
    t.bigint "sender_id"
    t.bigint "recipient_id"
    t.string "trigger_type"
    t.bigint "trigger_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "studio_id"
    t.index ["random_id"], name: "index_messages_on_random_id", unique: true
    t.index ["recipient_id"], name: "index_messages_on_recipient_id"
    t.index ["sender_id"], name: "index_messages_on_sender_id"
    t.index ["studio_id"], name: "index_messages_on_studio_id"
    t.index ["trigger_type", "trigger_id"], name: "index_messages_on_trigger_type_and_trigger_id"
  end

  create_table "milestone_challenge_positions", force: :cascade do |t|
    t.bigint "milestone_id", null: false
    t.string "challengeable_type", null: false
    t.bigint "challengeable_id", null: false
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["challengeable_type", "challengeable_id"], name: "index_milestone_challenge_positions_on_challengeable"
    t.index ["milestone_id"], name: "index_milestone_challenge_positions_on_milestone_id"
  end

  create_table "milestones", force: :cascade do |t|
    t.bigint "badge_id"
    t.string "name", default: "", null: false
    t.text "description", default: "", null: false
    t.datetime "archived_at", precision: nil
    t.datetime "published_at", precision: nil
    t.integer "position"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "ref_id"
    t.bigint "clone_source_id"
    t.index ["badge_id"], name: "index_milestones_on_badge_id"
    t.index ["clone_source_id"], name: "index_milestones_on_clone_source_id"
  end

  create_table "notification_subscriptions", force: :cascade do |t|
    t.string "subscribable_type"
    t.bigint "subscribable_id"
    t.bigint "user_id"
    t.bigint "host_id"
    t.boolean "is_subscribed", default: true, null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["host_id"], name: "index_notification_subscriptions_on_host_id"
    t.index ["subscribable_id", "subscribable_type", "user_id", "host_id"], name: "index_notification_subscriptions_unique_attribtes", unique: true
    t.index ["subscribable_type", "subscribable_id"], name: "index_notification_subscriptions_on_subscribable_type_and_id"
    t.index ["user_id"], name: "index_notification_subscriptions_on_user_id"
  end

  create_table "notifications", force: :cascade do |t|
    t.string "notifiable_type"
    t.bigint "notifiable_id"
    t.bigint "recipient_id"
    t.bigint "triggerer_id"
    t.datetime "read_at", precision: nil
    t.datetime "clicked_at", precision: nil
    t.datetime "emailed_at", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "custom_occasion", default: "", null: false
    t.jsonb "properties", default: {}, null: false
    t.index ["notifiable_type", "notifiable_id"], name: "index_notifications_on_notifiable_type_and_notifiable_id"
    t.index ["properties"], name: "index_notifications_on_properties", using: :gin
    t.index ["recipient_id"], name: "index_notifications_on_recipient_id"
    t.index ["triggerer_id"], name: "index_notifications_on_triggerer_id"
  end

  create_table "one_off_tasks", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.text "description", default: "", null: false
    t.bigint "category_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "ref_id"
    t.string "can_be_completed_by", default: "", null: false
    t.integer "points_target"
    t.text "points_instructions", default: "", null: false
    t.index ["category_id"], name: "index_one_off_tasks_on_category_id"
  end

  create_table "peer_reviews", force: :cascade do |t|
    t.bigint "reviewer_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "status", default: "", null: false
    t.datetime "status_changed_at", precision: nil
    t.string "peer_reviewable_type"
    t.bigint "peer_reviewable_id"
    t.index ["peer_reviewable_type", "peer_reviewable_id"], name: "index_peer_reviews_on_peer_reviewable_type_and_id"
    t.index ["reviewer_id", "created_at"], name: "index_peer_reviews_on_reviewer_and_date"
    t.index ["reviewer_id", "peer_reviewable_type", "peer_reviewable_id"], name: "index_peer_reviews_on_reviewable_and_reviewer_id", unique: true
    t.index ["reviewer_id"], name: "index_peer_reviews_on_reviewer_id"
  end

  create_table "plan_template_badge_assignments", force: :cascade do |t|
    t.bigint "badge_id"
    t.bigint "plan_template_level_id"
    t.bigint "category_id"
    t.integer "position"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["badge_id"], name: "index_plan_template_badge_assignments_on_badge_id"
    t.index ["category_id"], name: "index_plan_template_badge_assignments_on_category_id"
    t.index ["plan_template_level_id"], name: "index_plan_template_badge_assignments_on_plan_template_level_id"
  end

  create_table "plan_template_levels", force: :cascade do |t|
    t.bigint "plan_template_id"
    t.string "name", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "position"
    t.bigint "clone_source_id"
    t.index ["plan_template_id"], name: "index_plan_template_levels_on_plan_template_id"
  end

  create_table "plan_template_requirements", force: :cascade do |t|
    t.bigint "plan_template_id"
    t.bigint "category_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["category_id", "plan_template_id"], name: "index_requirements_on_category_id_and_plan_template_id", unique: true
    t.index ["category_id"], name: "index_plan_template_requirements_on_category_id"
    t.index ["plan_template_id"], name: "index_plan_template_requirements_on_plan_template_id"
  end

  create_table "plan_templates", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.bigint "studio_id"
    t.bigint "creator_id"
    t.string "status", default: "", null: false
    t.datetime "status_changed_at", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "ref_id"
    t.string "random_id", default: "", null: false
    t.boolean "is_default", default: false, null: false
    t.string "badge_size", default: "", null: false
    t.index ["creator_id"], name: "index_plan_templates_on_creator_id"
    t.index ["random_id"], name: "index_plan_templates_on_random_id", unique: true
    t.index ["studio_id"], name: "index_plan_templates_on_studio_id"
  end

  create_table "post_boards", force: :cascade do |t|
    t.bigint "studio_id"
    t.string "name", default: "", null: false
    t.string "random_id", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["random_id"], name: "index_post_boards_on_random_id", unique: true
    t.index ["studio_id"], name: "index_post_boards_on_studio_id"
  end

  create_table "posts", force: :cascade do |t|
    t.string "random_id", default: "", null: false
    t.string "title", default: "", null: false
    t.string "status", default: "", null: false
    t.datetime "status_changed_at", precision: nil
    t.text "content", default: "", null: false
    t.bigint "post_board_id"
    t.bigint "creator_id"
    t.boolean "is_pinned", default: false, null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "clone_source_id"
    t.index ["creator_id"], name: "index_posts_on_creator_id"
    t.index ["post_board_id"], name: "index_posts_on_post_board_id"
    t.index ["random_id"], name: "index_posts_on_random_id", unique: true
  end

  create_table "quality_scoring_tasks", force: :cascade do |t|
    t.bigint "survey_task_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.datetime "closed_at", precision: nil
    t.integer "min_quality_score"
    t.integer "max_quality_score"
    t.index ["survey_task_id"], name: "index_quality_scoring_tasks_on_survey_task_id"
  end

  create_table "ratings", force: :cascade do |t|
    t.string "rateable_type"
    t.bigint "rateable_id"
    t.bigint "user_id"
    t.integer "fun"
    t.integer "importance"
    t.integer "learning"
    t.text "comment"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "submission_type"
    t.bigint "submission_id"
    t.integer "overall"
    t.index ["rateable_type", "rateable_id"], name: "index_ratings_on_rateable_type_and_rateable_id"
    t.index ["submission_type", "submission_id"], name: "index_ratings_on_submission_type_and_submission_id"
    t.index ["user_id"], name: "index_ratings_on_user_id"
  end

  create_table "reflection_questions", force: :cascade do |t|
    t.string "content", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "ref_id"
  end

  create_table "school_enrollments", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "school_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "ref_id"
    t.string "role", default: "student", null: false
    t.index ["school_id"], name: "index_school_enrollments_on_school_id"
    t.index ["user_id"], name: "index_school_enrollments_on_user_id"
  end

  create_table "schools", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.string "city", default: "", null: false
    t.string "region", default: "", null: false
    t.string "zip", default: "", null: false
    t.string "country", default: "", null: false
    t.string "time_zone", default: "", null: false
    t.string "attendee_singular", default: "", null: false
    t.string "attendee_plural", default: "", null: false
    t.string "random_id", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.datetime "archived_at", precision: nil
    t.integer "ref_id"
    t.boolean "global_network", default: false
    t.text "auto_global_roles", default: [], array: true
    t.index ["random_id"], name: "index_schools_on_random_id", unique: true
  end

  create_table "sessions", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.date "start_date"
    t.date "end_date"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "year_id"
    t.integer "ref_id"
    t.index ["year_id"], name: "index_sessions_on_year_id"
  end

  create_table "smart_goal_rows", force: :cascade do |t|
    t.bigint "smart_method_id"
    t.bigint "user_id"
    t.date "date", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["smart_method_id"], name: "index_smart_goal_rows_on_smart_method_id"
    t.index ["user_id", "date", "smart_method_id"], name: "index_smart_goal_rows_on_user_date_method"
    t.index ["user_id"], name: "index_smart_goal_rows_on_user_id"
  end

  create_table "smart_goals", force: :cascade do |t|
    t.bigint "smart_method_id"
    t.float "start_at_value"
    t.float "end_at_value"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "ref_id"
    t.integer "points_target"
    t.index ["smart_method_id"], name: "index_smart_goals_on_smart_method_id"
  end

  create_table "smart_methods", force: :cascade do |t|
    t.bigint "category_id"
    t.string "name", default: "", null: false
    t.string "unit_of_measure", default: "", null: false
    t.string "verb_present_tense", default: "", null: false
    t.string "verb_past_tense", default: "", null: false
    t.string "additional_question", default: "", null: false
    t.string "random_id", default: "", null: false
    t.float "points_conversion", default: 0.0, null: false
    t.date "archived_at"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "structure", default: "", null: false
    t.text "description", default: "", null: false
    t.integer "ref_id"
    t.string "unit_of_measure_plural", default: "", null: false
    t.boolean "swap_verb_unit_order", default: false, null: false
    t.string "additional_question_requirement", default: "none", null: false
    t.index ["category_id"], name: "index_smart_methods_on_category_id"
    t.index ["random_id"], name: "index_smart_methods_on_random_id", unique: true
  end

  create_table "speech_intents", force: :cascade do |t|
    t.string "name", null: false
    t.string "intent_type", null: false
    t.string "intentable_type", null: false
    t.bigint "intentable_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["intentable_type", "intentable_id"], name: "index_speech_intents_on_intentable"
  end

  create_table "studio_enrollments", force: :cascade do |t|
    t.bigint "school_enrollment_id"
    t.bigint "studio_id"
    t.date "start_date"
    t.date "end_date"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "ref_id"
    t.boolean "is_primary_studio", default: false, null: false
    t.index ["school_enrollment_id"], name: "index_studio_enrollments_on_school_enrollment_id"
    t.index ["studio_id", "school_enrollment_id"], name: "index_studio_enrollments_on_studio_id_and_school_enrollment_id", unique: true
    t.index ["studio_id"], name: "index_studio_enrollments_on_studio_id"
  end

  create_table "studios", force: :cascade do |t|
    t.bigint "school_id"
    t.string "name", default: "", null: false
    t.string "weekly_tracker", default: "", null: false
    t.boolean "uses_badges", default: false, null: false
    t.boolean "uses_eagle_bucks", default: false, null: false
    t.string "random_id", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.datetime "archived_at", precision: nil
    t.integer "ref_id"
    t.boolean "uses_post_board", default: false, null: false
    t.boolean "uses_time_based_badge_plans", default: false, null: false
    t.string "weekly_tracker_days_of_the_week", default: "", null: false
    t.boolean "uses_challenge_points", default: true, null: false
    t.boolean "can_students_post_on_post_boards", default: true, null: false
    t.boolean "uses_calendar", default: true, null: false
    t.boolean "can_students_create_challenges", default: true, null: false
    t.boolean "uses_tracker_notes", default: true, null: false
    t.boolean "uses_mentors_module", default: false, null: false
    t.string "mentor_intro_video", default: "", null: false
    t.boolean "uses_badge_planning", default: true, null: false
    t.boolean "uses_comments", default: true, null: false
    t.boolean "uses_360_surveys", default: false, null: false
    t.string "use_ratings_by_default", default: "enabled", null: false
    t.string "custom_name_for_eagle_bucks", default: "", null: false
    t.string "badge_plan_tile_size", default: "sm", null: false
    t.boolean "can_be_used_as_template", default: false, null: false
    t.boolean "is_excluded_from_directory", default: false, null: false
    t.bigint "clone_source_id"
    t.text "calendar_embed_code", default: "", null: false
    t.string "where_can_students_comment", default: "everywhere", null: false
    t.boolean "should_show_next_up_in_weekly_tracker", default: true, null: false
    t.text "description", default: "", null: false
    t.string "studio_type"
    t.index ["clone_source_id"], name: "index_studios_on_clone_source_id"
    t.index ["random_id"], name: "index_studios_on_random_id", unique: true
    t.index ["school_id"], name: "index_studios_on_school_id"
  end

  create_table "submissions", force: :cascade do |t|
    t.text "title", default: "", null: false
    t.text "content", default: "", null: false
    t.bigint "user_id"
    t.datetime "archived_at", precision: nil
    t.string "random_id", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.float "value_achieved"
    t.text "additional_answer", default: "", null: false
    t.bigint "challenge_id"
    t.integer "points_earned"
    t.integer "ref_id"
    t.text "legacy_link", default: "", null: false
    t.boolean "opt_out", default: false, null: false
    t.index ["challenge_id", "user_id"], name: "index_submissions_on_challenge_id_and_user_id", unique: true
    t.index ["challenge_id"], name: "index_submissions_on_challenge_id"
    t.index ["user_id", "challenge_id", "updated_at"], name: "index_submissions_on_user_challenge_updated"
    t.index ["user_id"], name: "index_submissions_on_user_id"
  end

  create_table "survey_quality_scores", force: :cascade do |t|
    t.bigint "survey_question_submission_id"
    t.bigint "reviewer_id"
    t.integer "score"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["reviewer_id"], name: "index_survey_quality_scores_on_reviewer_id"
    t.index ["survey_question_submission_id"], name: "index_survey_quality_scores_on_survey_question_submission_id"
  end

  create_table "survey_question_submissions", force: :cascade do |t|
    t.bigint "survey_reviewee_submission_id"
    t.bigint "survey_question_id"
    t.integer "rating"
    t.text "comment", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "discarder_id"
    t.datetime "discarded_at", precision: nil
    t.index ["discarder_id"], name: "index_survey_question_submissions_on_discarder_id"
    t.index ["survey_question_id"], name: "index_survey_question_submissions_on_survey_question_id"
    t.index ["survey_reviewee_submission_id"], name: "index_surveyquestionsubmissions_on_surveyrevieweesubmissionid"
  end

  create_table "survey_questions", force: :cascade do |t|
    t.text "content", default: "", null: false
    t.bigint "survey_task_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "comment", default: "", null: false
    t.string "rating", default: "", null: false
    t.index ["survey_task_id"], name: "index_survey_questions_on_survey_task_id"
  end

  create_table "survey_reviewee_assignments", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "survey_task_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["survey_task_id"], name: "index_survey_reviewee_assignments_on_survey_task_id"
    t.index ["user_id"], name: "index_survey_reviewee_assignments_on_user_id"
  end

  create_table "survey_reviewee_submissions", force: :cascade do |t|
    t.bigint "reviewer_id"
    t.bigint "reviewee_id"
    t.bigint "survey_task_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "submission_id"
    t.index ["reviewee_id"], name: "index_survey_reviewee_submissions_on_reviewee_id"
    t.index ["reviewer_id"], name: "index_survey_reviewee_submissions_on_reviewer_id"
    t.index ["submission_id"], name: "index_survey_reviewee_submissions_on_submission_id"
    t.index ["survey_task_id"], name: "index_survey_reviewee_submissions_on_survey_task_id"
  end

  create_table "survey_tasks", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.text "description", default: "", null: false
    t.boolean "has_quality_scoring", default: false, null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "category_id"
    t.integer "points_target"
    t.text "points_instructions", default: "", null: false
    t.datetime "closed_at", precision: nil
    t.datetime "results_reviewed_at", precision: nil
    t.integer "max_rating"
    t.integer "min_rating"
    t.boolean "can_self_review", default: false, null: false
    t.string "reviewee_group_type", default: "", null: false
    t.index ["category_id"], name: "index_survey_tasks_on_category_id"
  end

  create_table "taggings", force: :cascade do |t|
    t.bigint "tag_id", null: false
    t.string "taggable_type", null: false
    t.bigint "taggable_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["tag_id"], name: "index_taggings_on_tag_id"
    t.index ["taggable_type", "taggable_id"], name: "index_taggings_on_taggable"
  end

  create_table "tags", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tracker_notes", force: :cascade do |t|
    t.date "date"
    t.bigint "user_id"
    t.text "content", default: "", null: false
    t.bigint "category_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "parent_type"
    t.bigint "parent_id"
    t.index ["category_id"], name: "index_tracker_notes_on_category_id"
    t.index ["parent_type", "parent_id"], name: "index_tracker_notes_on_parent_type_and_parent_id"
    t.index ["user_id", "date"], name: "index_tracker_notes_on_user_and_date"
    t.index ["user_id"], name: "index_tracker_notes_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "first_name", default: "", null: false
    t.string "last_name", default: "", null: false
    t.text "notes", default: "", null: false
    t.string "role", default: "", null: false
    t.string "email", default: "", null: false
    t.string "random_id", default: "", null: false
    t.date "birth_date"
    t.string "auth0_uid", default: "", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.datetime "archived_at", precision: nil
    t.boolean "can_edit_history", default: false, null: false
    t.integer "ref_id"
    t.datetime "last_seen_at", precision: nil
    t.string "nickname", default: "", null: false
    t.text "about", default: "", null: false
    t.jsonb "notification_settings", default: {}, null: false
    t.string "login_token", default: "", null: false
    t.boolean "learner_mode_enabled"
    t.index ["auth0_uid"], name: "index_users_on_auth0_uid", unique: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["notification_settings"], name: "index_users_on_notification_settings", using: :gin
    t.index ["random_id"], name: "index_users_on_random_id", unique: true
  end

  create_table "versions", force: :cascade do |t|
    t.string "item_type"
    t.bigint "item_id"
    t.bigint "user_id"
    t.string "event", default: "", null: false
    t.jsonb "object_attributes", default: {}, null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "random_id", default: "", null: false
    t.datetime "object_from", precision: nil, null: false
    t.index ["item_type", "item_id"], name: "index_versions_on_item_type_and_item_id"
    t.index ["random_id"], name: "index_versions_on_random_id", unique: true
    t.index ["user_id"], name: "index_versions_on_user_id"
  end

  create_table "years", force: :cascade do |t|
    t.date "start_date"
    t.date "end_date"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.bigint "studio_id"
    t.integer "ref_id"
    t.index ["studio_id"], name: "index_years_on_studio_id"
  end

  add_foreign_key "access_and_use_agreements", "users"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "attachments", "schools"
  add_foreign_key "attachments", "users"
  add_foreign_key "badge_assignments", "badge_plans"
  add_foreign_key "badge_assignments", "badges"
  add_foreign_key "badge_assignments", "categories", column: "placeholder_category_id"
  add_foreign_key "badge_assignments", "plan_template_levels"
  add_foreign_key "badge_assignments", "sessions"
  add_foreign_key "badge_assignments", "users", column: "approver_id"
  add_foreign_key "badge_plans", "plan_templates"
  add_foreign_key "badge_plans", "users"
  add_foreign_key "badge_plans", "years", column: "start_year_id"
  add_foreign_key "badge_submissions", "badge_assignments"
  add_foreign_key "badge_tasks", "milestones"
  add_foreign_key "badges", "badges", column: "clone_source_id"
  add_foreign_key "badges", "categories"
  add_foreign_key "badges", "users", column: "creator_id"
  add_foreign_key "bug_reports", "users"
  add_foreign_key "calendars", "studios"
  add_foreign_key "cash_appeals", "cash_transactions"
  add_foreign_key "cash_appeals", "users"
  add_foreign_key "cash_appeals", "users", column: "reviewer_id"
  add_foreign_key "cash_balances", "studios"
  add_foreign_key "cash_balances", "users"
  add_foreign_key "cash_resets", "studios"
  add_foreign_key "cash_resets", "users", column: "resetter_id"
  add_foreign_key "cash_transaction_reasons", "studios"
  add_foreign_key "cash_transactions", "cash_resets"
  add_foreign_key "cash_transactions", "cash_transaction_reasons", column: "for_id"
  add_foreign_key "cash_transactions", "studios"
  add_foreign_key "cash_transactions", "users", column: "from_id"
  add_foreign_key "cash_transactions", "users", column: "to_id"
  add_foreign_key "cash_transactions", "users", column: "undoer_id"
  add_foreign_key "categories", "studios"
  add_foreign_key "challenge_assignments", "challenges"
  add_foreign_key "challenge_assignments", "users"
  add_foreign_key "challenges", "users", column: "creator_id"
  add_foreign_key "comments", "users"
  add_foreign_key "comments", "users", column: "host_id"
  add_foreign_key "council_memberships", "studios"
  add_foreign_key "council_memberships", "users"
  add_foreign_key "custom_due_dates", "challenges"
  add_foreign_key "custom_due_dates", "users"
  add_foreign_key "donut_points", "challenges"
  add_foreign_key "donut_points", "users"
  add_foreign_key "mentor_category_hidings", "categories"
  add_foreign_key "mentor_category_hidings", "studios"
  add_foreign_key "mentor_invites", "users"
  add_foreign_key "mentorships", "mentor_invites", column: "invite_id"
  add_foreign_key "mentorships", "studios"
  add_foreign_key "mentorships", "users", column: "mentee_id"
  add_foreign_key "mentorships", "users", column: "mentor_id"
  add_foreign_key "messages", "studios"
  add_foreign_key "messages", "users", column: "recipient_id"
  add_foreign_key "messages", "users", column: "sender_id"
  add_foreign_key "milestone_challenge_positions", "milestones"
  add_foreign_key "milestones", "badges"
  add_foreign_key "milestones", "milestones", column: "clone_source_id"
  add_foreign_key "notification_subscriptions", "users"
  add_foreign_key "notification_subscriptions", "users", column: "host_id"
  add_foreign_key "notifications", "users", column: "recipient_id"
  add_foreign_key "notifications", "users", column: "triggerer_id"
  add_foreign_key "one_off_tasks", "categories"
  add_foreign_key "peer_reviews", "users", column: "reviewer_id"
  add_foreign_key "plan_template_badge_assignments", "badges"
  add_foreign_key "plan_template_badge_assignments", "categories"
  add_foreign_key "plan_template_badge_assignments", "plan_template_levels"
  add_foreign_key "plan_template_levels", "plan_templates"
  add_foreign_key "plan_template_requirements", "categories"
  add_foreign_key "plan_template_requirements", "plan_templates"
  add_foreign_key "plan_templates", "studios"
  add_foreign_key "plan_templates", "users", column: "creator_id"
  add_foreign_key "post_boards", "studios"
  add_foreign_key "posts", "post_boards"
  add_foreign_key "posts", "users", column: "creator_id"
  add_foreign_key "quality_scoring_tasks", "survey_tasks"
  add_foreign_key "ratings", "users"
  add_foreign_key "school_enrollments", "schools"
  add_foreign_key "school_enrollments", "users"
  add_foreign_key "sessions", "years"
  add_foreign_key "smart_goal_rows", "smart_methods"
  add_foreign_key "smart_goal_rows", "users"
  add_foreign_key "smart_goals", "smart_methods"
  add_foreign_key "smart_methods", "categories"
  add_foreign_key "studio_enrollments", "school_enrollments"
  add_foreign_key "studio_enrollments", "studios"
  add_foreign_key "studios", "schools"
  add_foreign_key "submissions", "challenges"
  add_foreign_key "submissions", "users"
  add_foreign_key "survey_quality_scores", "survey_question_submissions"
  add_foreign_key "survey_quality_scores", "users", column: "reviewer_id"
  add_foreign_key "survey_question_submissions", "survey_questions"
  add_foreign_key "survey_question_submissions", "survey_reviewee_submissions"
  add_foreign_key "survey_question_submissions", "users", column: "discarder_id"
  add_foreign_key "survey_questions", "survey_tasks"
  add_foreign_key "survey_reviewee_assignments", "survey_tasks"
  add_foreign_key "survey_reviewee_assignments", "users"
  add_foreign_key "survey_reviewee_submissions", "submissions"
  add_foreign_key "survey_reviewee_submissions", "survey_tasks"
  add_foreign_key "survey_reviewee_submissions", "users", column: "reviewee_id"
  add_foreign_key "survey_reviewee_submissions", "users", column: "reviewer_id"
  add_foreign_key "survey_tasks", "categories"
  add_foreign_key "taggings", "tags"
  add_foreign_key "tracker_notes", "categories"
  add_foreign_key "tracker_notes", "users"
  add_foreign_key "versions", "users"
end
