# frozen_string_literal: true

require 'test_helper'

class LaunchTest < ActiveSupport::TestCase
  def setup
    @user = create(:user, :student)
    @school = create(:school)
    @studio = create(:studio, school: @school)
    @milestone = create(:milestone, badge: create(:badge, studio: @studio))
  end

  test 'should be valid with all required attributes' do
    launch = build(:launch, milestone: @milestone)
    launch_challenge = build(:challenge, challengeable: launch, studio: @studio, school: @school)

    launch_challenge.save!

    assert launch.valid?
  end

  test 'creates milestone_challenge_position after creation' do
    launch = build(:launch, milestone: @milestone)
    launch_challenge = build(:challenge, challengeable: launch, studio: @studio, school: @school)

    launch_challenge.save!

    position = MilestoneChallengePosition.find_by(
      challengeable_type: 'Launch',
      challengeable_id: launch_challenge.challengeable_id
    )

    assert_not_nil position
  end

  test 'active_through_tree? returns true when badge is published and milestone is active' do
    badge = create(:badge, :published, studio: @studio)
    milestone = create(:milestone, badge: badge)
    launch = create(:launch, milestone: milestone)

    assert launch.active_through_tree?
  end

  test 'active_through_tree? returns false when badge is trashed' do
    badge = create(:badge, studio: @studio, status: 'trash')
    milestone = create(:milestone, badge: badge)
    launch = create(:launch, milestone: milestone)

    assert_not launch.active_through_tree?
  end

  test 'active_through_tree? returns false when milestone is archived' do
    badge = create(:badge, :published, studio: @studio)
    milestone = create(:milestone, badge: badge, archived_at: Time.current)
    launch = create(:launch, milestone: milestone)

    assert_not launch.active_through_tree?
  end

  test 'active_through_tree? returns false when both badge is trashed and milestone is archived' do
    badge = create(:badge, studio: @studio, status: 'trash')
    milestone = create(:milestone, badge: badge, archived_at: Time.current)
    launch = create(:launch, milestone: milestone)

    assert_not launch.active_through_tree?
  end
end
