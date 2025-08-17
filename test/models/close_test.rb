# frozen_string_literal: true

require 'test_helper'

class CloseTest < ActiveSupport::TestCase
  def setup
    @milestone = create(:milestone)
  end

  test 'is valid with valid attributes' do
    close = Close.new(milestone: @milestone)
    assert close.valid?
  end

  test 'is invalid without milestone' do
    close = Close.new(milestone: nil)
    assert_not close.valid?
    assert_includes close.errors[:milestone], 'must exist'
  end

  test 'creates milestone_challenge_position after creation' do
    close = build(:close, milestone: @milestone)
    build(:challenge, challengeable: close, parent: @milestone).save!

    position = MilestoneChallengePosition.find_by(challengeable_type: 'Close', challengeable_id: close.id)
    assert_not_nil position
  end

  test 'active_through_tree? returns true when badge is published and milestone is active' do
    badge = create(:badge, :published)
    milestone = create(:milestone, badge: badge)
    close = create(:close, milestone: milestone)

    assert close.active_through_tree?
  end

  test 'active_through_tree? returns false when badge is trashed' do
    badge = create(:badge, status: 'trash')
    milestone = create(:milestone, badge: badge)
    close = create(:close, milestone: milestone)

    assert_not close.active_through_tree?
  end

  test 'active_through_tree? returns false when milestone is archived' do
    badge = create(:badge, :published)
    milestone = create(:milestone, badge: badge, archived_at: Time.current)
    close = create(:close, milestone: milestone)

    assert_not close.active_through_tree?
  end

  test 'active_through_tree? returns false when both badge is trashed and milestone is archived' do
    badge = create(:badge, status: 'trash')
    milestone = create(:milestone, badge: badge, archived_at: Time.current)
    close = create(:close, milestone: milestone)

    assert_not close.active_through_tree?
  end
end
