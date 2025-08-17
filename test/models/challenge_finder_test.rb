# frozen_string_literal: true

require 'test_helper'

class ChallengeFinderTest < ActiveSupport::TestCase
  def setup
    @school = create(:school)
    @studio = create(:studio, school: @school)
    @user = create(:user, :student)
    @viewer = create(:user, :guide)

    # Enable launch module for testing
    Flipper.enable(:launch_module, @school)

    # Create a week range for testing
    @start_date = Time.current.beginning_of_week
    @end_date = @start_date.end_of_week.end_of_day
    @date_range = @start_date..@end_date
    @due_date = @start_date + 2.days
  end

  # Tests for our specific bug fix: ensuring launches from trashed badges are filtered out
  test 'excludes launches from trashed badges' do
    trashed_badge = create(:badge, studio: @studio, status: 'trash')
    milestone = create(:milestone, badge: trashed_badge)
    launch = create(:launch, milestone: milestone)

    create(:challenge,
           challengeable: launch,
           parent: milestone,
           studio: @studio,
           school: @school,
           due_date: @due_date,
           status: 'published')

    finder = ChallengeFinder.new(
      studio: @studio,
      user: @user,
      viewer: @viewer,
      due_date: @date_range
    )

    challenges = finder.call
    launch_challenges = challenges.select { |c| c.challengeable_type == 'Launch' }

    assert_equal 0, launch_challenges.count
  end

  # Tests for our specific bug fix: ensuring closes from trashed badges are filtered out
  test 'excludes closes from trashed badges' do
    trashed_badge = create(:badge, studio: @studio, status: 'trash')
    milestone = create(:milestone, badge: trashed_badge)
    close = create(:close, milestone: milestone)

    create(:challenge,
           challengeable: close,
           parent: milestone,
           studio: @studio,
           school: @school,
           due_date: @due_date,
           status: 'published')

    finder = ChallengeFinder.new(
      studio: @studio,
      user: @user,
      viewer: @viewer,
      due_date: @date_range
    )

    challenges = finder.call
    close_challenges = challenges.select { |c| c.challengeable_type == 'Close' }

    assert_equal 0, close_challenges.count
  end

  # Test that the fix works for archived milestones as well
  test 'excludes launches from archived milestones' do
    published_badge = create(:badge, :published, studio: @studio)
    archived_milestone = create(:milestone, badge: published_badge, archived_at: Time.current)
    launch = create(:launch, milestone: archived_milestone)

    create(:challenge,
           challengeable: launch,
           parent: archived_milestone,
           studio: @studio,
           school: @school,
           due_date: @due_date,
           status: 'published')

    finder = ChallengeFinder.new(
      studio: @studio,
      user: @user,
      viewer: @viewer,
      due_date: @date_range
    )

    challenges = finder.call
    launch_challenges = challenges.select { |c| c.challengeable_type == 'Launch' }

    assert_equal 0, launch_challenges.count
  end

  test 'excludes closes from archived milestones' do
    published_badge = create(:badge, :published, studio: @studio)
    archived_milestone = create(:milestone, badge: published_badge, archived_at: Time.current)
    close = create(:close, milestone: archived_milestone)

    create(:challenge,
           challengeable: close,
           parent: archived_milestone,
           studio: @studio,
           school: @school,
           due_date: @due_date,
           status: 'published')

    finder = ChallengeFinder.new(
      studio: @studio,
      user: @user,
      viewer: @viewer,
      due_date: @date_range
    )

    challenges = finder.call
    close_challenges = challenges.select { |c| c.challengeable_type == 'Close' }

    assert_equal 0, close_challenges.count
  end
end
