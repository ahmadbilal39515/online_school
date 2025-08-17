namespace :positions do
  desc "Migrate existing position data to unified milestone_challenge_positions table (Optimized)"
  task migrate_to_unified: :environment do
    puts "Starting optimized position migration..."

    total_milestones = Milestone.count
    processed_count = 0
    total_positions_created = 0

    Milestone.includes(:badge_tasks, :launches, :closes).find_in_batches(batch_size: 1000) do |milestones|
      milestones.each do |milestone|
        batch_array = []
        challenges_with_positions = []

        milestone.badge_tasks.each do |badge_task|
          challenges_with_positions << {
            challengeable: badge_task,
            position: badge_task.read_attribute(:position) || Float::INFINITY
          }
        end

        milestone.launches.each do |launch|
          challenges_with_positions << {
            challengeable: launch,
            position: launch.read_attribute(:position) || Float::INFINITY
          }
        end

        milestone.closes.each do |close|
          challenges_with_positions << {
            challengeable: close,
            position: close.read_attribute(:position) || Float::INFINITY
          }
        end

        challenges_with_positions.sort_by { |item| item[:position] }.each_with_index do |item, index|
          batch_array << {
            milestone_id: milestone.id,
            challengeable_type: item[:challengeable].class.name,
            challengeable_id: item[:challengeable].id,
            position: index + 1,
            created_at: Time.current,
            updated_at: Time.current
          }
        end

        unless batch_array.empty?
          MilestoneChallengePosition.transaction do
            MilestoneChallengePosition.insert_all!(batch_array)
          end
          total_positions_created += batch_array.length
        end

        processed_count += 1

        if processed_count % 1000 == 0 || processed_count == total_milestones
          percentage = ((processed_count.to_f / total_milestones) * 100).round(2)
          puts "Processed #{processed_count} / #{total_milestones} milestones (#{percentage}%) - Created #{total_positions_created} position records"
        end
      end
    end

    puts "Migration complete!"
    puts "Total milestones processed: #{processed_count}"
    puts "Total position records created: #{total_positions_created}"
  end

  desc "Verify migration data integrity"
  task verify_migration: :environment do
    puts "Verifying migration data integrity..."

    issues_found = 0

    Milestone.find_each do |milestone|
      badge_tasks_count = milestone.badge_tasks.count
      launches_count = milestone.launches.count
      closes_count = milestone.closes.count
      total_challenges = badge_tasks_count + launches_count + closes_count
      position_records_count = MilestoneChallengePosition.where(milestone: milestone).count

      if position_records_count != total_challenges
        puts "Milestone #{milestone.id} (#{milestone.name}): Expected #{total_challenges} positions, found #{position_records_count}"
        issues_found += 1
      else
        puts "Milestone #{milestone.id} (#{milestone.name}): #{position_records_count} positions verified"
      end
    end

    if issues_found == 0
      puts "All milestones verified successfully!"
    else
      puts "Found #{issues_found} issues that need attention"
    end
  end

  desc "Rollback migration (remove all position records)"
  task rollback: :environment do
    puts "Rolling back migration..."
    count = MilestoneChallengePosition.count
    MilestoneChallengePosition.delete_all

    puts "Deleted #{count} position records"
    puts "Rollback complete!"
  end
end
