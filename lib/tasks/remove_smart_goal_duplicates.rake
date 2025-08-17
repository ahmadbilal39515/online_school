desc "Remove Smart Goal Duplicates"
task :remove_smart_goal_duplicates => :environment do
  puts "Start Removing SMART Goal Duplicates... 🗑"

  sms = SmartMethod.all.includes(:studio).select { |s| s.studio.mslp? }.map(&:id)
  challenges = Challenge.where(id: SmartGoal.where(smart_method_id: sms).includes(:challenge).map(&:challenge))

  challenges.each do |c|
    challenges.where(due_date: c.due_date, creator: c.creator).where.not(id: c.id).includes(:challengeable).map(&:challengeable).each do |ca|
      if Challenge.exists?(id: c) && (c.challengeable.smart_method == ca.smart_method)
        ca.destroy
      end
    end
  end
end
