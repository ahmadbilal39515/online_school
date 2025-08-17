desc "Sync all badge plans with their plan templates"

task :reset_which_studios_can_be_used_as_templates => :environment do
  Studio.update_all(can_be_used_as_template: false)
  School.find(School::TEMPLATE_SCHOOL_ID).studios.update_all(can_be_used_as_template: true)
end

task :add_magic_link_to_all_mentors => :environment do
  User.mentors.map { |m| m.update_column(:login_token, SecureRandom.hex(24)) }
end

task :deprecate_has_peer_approvals => :environment do
  Challenge.where(has_peer_approvals: false).where("number_of_peer_approvals_required > ?", 0).update_all(number_of_peer_approvals_required: 0)
end

task :add_position_to_all_plan_template_levels => :environment do
  PlanTemplate.all.includes(:levels).map { |p| p.levels.oldest.each_with_index { |l, i| l.update_attribute(:position, i + 1) } }
end

task :update_smart_goals_and_methods_after_es_and_ms_consolidation => :environment do
  SmartMethod.where.not(additional_question: "").update_all additional_question_requirement: "required"
  SmartMethod.where(structure: "").update_all structure: "points", points_conversion: 1, unit_of_measure: "Point", unit_of_measure_plural: "Points"
  Submission.where(challenge: Challenge.where(challengeable: SmartGoal.where(smart_method: SmartMethod.where(structure: "points"))), value_achieved: nil).where.not(points_earned: nil).map { |s| s.update_attribute(:value_achieved, s.points_earned) if ( s.points_earned && s.points_earned > 0 ) }
end

task :plan_template_randomize_ids_and_add_status => :environment do
  puts "Randomizing IDs for all Plan Templates"

  PlanTemplate.update_all(status: "published")
  PlanTemplate.all.map { |p| p.update_column(:random_id, SecureRandom.hex(4)) }
end

task :add_peer_reviewable_to_peer_reviews => :environment do
  PeerReview.select(:badge_assignment_id, :reviewer_id).group(:badge_assignment_id, :reviewer_id).having("count(*) > 1").each do |group|
   PeerReview.where(badge_assignment_id: group.badge_assignment_id, reviewer_id: group.reviewer_id).order(id: :asc).each_with_index do |review, i|
     @review = review
     if i == 0
       @first_review = @review
     else
       @review.destroy
     end
   end
  end

  PeerReview.all.map { |p| p.update(peer_reviewable_type: "BadgeAssignment", peer_reviewable_id: p.badge_assignment_id) if p.badge_assignment_id.present? }
end

task :sync_badge_plans_and_plan_templates => :environment do
  puts "Syncing badge plans and plan templates"

  BadgePlan.all.map(&:sync_with_plan_template)
end

task :update_to_correct_position_for_all_milestones_and_badge_challenges => :environment do
  Badge.all.includes(milestones: [badge_tasks: :challenge]).active.each do |badge|
    badge.milestones.active.each.with_index(1) do |milestone, index|
      milestone.update_column :position, index
      milestone.badge_tasks.active_and_draft.each.with_index(1) do |challenge, index|
        challenge.update_column :position, index
      end
    end
  end
end

task :sync_austin_badge_plans_and_plan_templates => :environment do
  puts "Syncing Austin badge plans and plan templates"

  School.find_by(random_id: "99aa89c9").studios.map { |s| s.badge_plans.map(&:sync_with_plan_template) }
end

desc "Change No due date challenges to eagle scheduled"
task :change_no_due_date_challenges_to_student_scheduled => :environment do
  puts "Change 'no due date' challenges to be eagle-scheduled for a school"

  Challenge.where(challengeable_type: "BadgeTask", status: ["published", "draft"], due_date: nil, can_have_custom_due_dates: false).update_all(can_have_custom_due_dates: true)
end

desc "Change No due date challenges to eagle scheduled"
task :fix_badge_tasks_milestone_id_disparity => :environment do
  puts "fix_badge_tasks_milestone_id_disparity"

  BadgeTask.all.includes(:challenge).select { |b| b.update_attribute(:milestone_id, b.challenge.parent_id) if b.milestone_id != b.challenge.parent_id }
end

desc 'Counter cache for project has many tasks'
task challenge_submissions_reset_counters: :environment do
  Challenge.find_each do |c|
    Challenge.reset_counters c.id, :submissions
  end
end

desc 'Set default days of the week for Weekly Trackers'
task set_default_days_of_the_week_for_studio_weekly_trackers: :environment do
  days = Date::DAYNAMES.rotate.first(5)
  Studio.where(weekly_tracker_days_of_the_week: "").each do |s|
    s.update_attribute :weekly_tracker_days_of_the_week, days
  end
end
