# frozen_string_literal: true

require 'test_helper'
class SchedulableTest < ActiveSupport::TestCase
  def setup
    @school = create(:school)
    @studio = create(:studio, school: @school)
    @badge = create(
      :badge,
      studio: @studio,
      challenge_auto_schedule_start_date: Time.zone.now + 2,
      launch_auto_schedule_start_date: Time.zone.now + 3,
      close_auto_schedule_start_date: Time.zone.now + 4,
    )

    @launch_start_date = Date.parse('2025-08-01')
    @challenge_start_date = Date.parse('2025-08-03')
    @close_start_date = Date.parse('2025-08-05')
    @delivery_days = %w[monday wednesday friday]
  end

  test 'should schedule due_dates for all valid challenges' do
    @badge.challenges.each { |c| c.update!(scheduled_day: 2) }

    @badge.schedule_challenges(
      launch_start_date: @launch_start_date,
      challenge_start_date: @challenge_start_date,
      close_start_date: @close_start_date,
      delivery_days: @delivery_days
    )

    @badge.challenges.each do |challenge|
      assert_not_nil challenge.reload.due_date, "Challenge #{challenge.id} should be scheduled"
    end
  end

  test 'should not schedule due_dates if scheduled_day is missing' do
    @badge.challenges.each { |c| c.update!(scheduled_day: nil) }

    @badge.schedule_challenges(
      launch_start_date: @launch_start_date,
      challenge_start_date: @challenge_start_date,
      close_start_date: @close_start_date,
      delivery_days: @delivery_days
    )

    @badge.challenges.each do |challenge|
      assert_nil challenge.reload.due_date, "Challenge #{challenge.id} should not be scheduled"
    end
  end

  test 'should handle negative scheduled_days (scheduling before start)' do
    # Create a challenge with proper badge association
    milestone = create(:milestone, badge: @badge)
    badge_task = build(:badge_task, milestone: milestone)

    challenge = build(
      :challenge,
      parent_type: 'Milestone',
      parent_id: milestone.id,
      challengeable: badge_task
    )

    challenge.save!

    assert_not_nil challenge, 'Expected a schedulable challenge'
    challenge.update!(scheduled_day: -1)

    @badge.schedule_challenges(
      launch_start_date: @launch_start_date,
      challenge_start_date: @challenge_start_date,
      close_start_date: @close_start_date,
      delivery_days: @delivery_days
    )

    challenge.reload
    assert_not_nil challenge.due_date, 'Negative scheduled_day should still produce a due_date'
    assert challenge.due_date < @challenge_start_date.end_of_day, 'Due date should be before start date'
  end

  test 'should return correct start date based on challengeable type' do
    assert_equal @launch_start_date,
                 @badge.send(:auto_schedule_start_date_for, 'Launch', @launch_start_date, @close_start_date,
                             @challenge_start_date)

    assert_equal @challenge_start_date,
                 @badge.send(:auto_schedule_start_date_for, 'BadgeTask', @launch_start_date, @close_start_date,
                             @challenge_start_date)

    assert_equal @challenge_start_date,
                 @badge.send(:auto_schedule_start_date_for, 'Close', @launch_start_date, @close_start_date,
                             @challenge_start_date)

    assert_equal Date.today,
                 @badge.send(:auto_schedule_start_date_for, 'UnknownType', @launch_start_date, @close_start_date,
                             @challenge_start_date)
  end
end
