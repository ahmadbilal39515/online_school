desc "Sync all badge plans with their plan templates"

task :deduplication_of_submissions => :environment do
  Submission.select(:user_id,:challenge_id).group(:user_id,:challenge_id).having("count(*) > 1").each do |group|
   Submission.where(user_id: group.user_id, challenge_id: group.challenge_id).order(id: :asc).each_with_index do |submission, i|
     @submission = submission
     if i == 0
       @first_submission = @submission
     else
       @first_submission.update_attribute(:points_earned, @submission.points_earned) if (@submission.points_earned.presence || 0) > (@first_submission.points_earned.presence || 0)
       @first_submission.update_attribute(:content, @submission.content) if (@submission.content.size) > (@first_submission.content.size)
       @submission.destroy
     end
   end
  end
end

task :deduplication_of_badge_submissions => :environment do
  BadgeSubmission.select(:badge_assignment_id).group(:badge_assignment_id).having("count(*) > 1").each do |group|
   BadgeSubmission.where(badge_assignment_id: group.badge_assignment_id).order(id: :asc).each_with_index do |submission, i|
     @submission = submission
     if i == 0
       @first_submission = @submission
     else
       @submission.destroy
     end
   end
  end
end

task :group_submission_duplicates => :environment do
  Submission.select(:user_id,:challenge_id).group(:user_id,:challenge_id).having("count(*) > 1").size
end

task :greater_points_on_duplicate_subs => :environment do
  puts "Greater points on the latter submission"
  bucket = []

  Submission.select(:user_id,:challenge_id).group(:user_id,:challenge_id).having("count(*) > 1").each do |group|
   Submission.where(user_id: group.user_id, challenge_id: group.challenge_id).order(id: :asc).each_with_index do |submission, i|
     @submission = submission
     if i == 0
       @first_submission = @submission
     else
       (bucket << [@first_submission.id, @submission.id]) if (@submission.points_earned.presence || 0) > (@first_submission.points_earned.presence || 0)
     end
   end
  end
end

task :more_content_on_duplicate_subs => :environment do
  puts "Different non-empty submission text"
  bucket = []

  Submission.select(:user_id,:challenge_id).group(:user_id,:challenge_id).having("count(*) > 1").each do |group|
   Submission.where(user_id: group.user_id, challenge_id: group.challenge_id).order(id: :asc).each_with_index do |submission, i|
     @submission = submission
     if i == 0
       @first_submission = @submission
     else
       (bucket << [@first_submission.id, @submission.id]) if (@submission.points_earned.presence || 0) > (@first_submission.points_earned.presence || 0)
     end
   end
  end
end
