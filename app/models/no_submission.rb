class NoSubmission
  attr_reader :challenge, :user

  delegate :due_date, :due_date_for, :can_have_points_claimed,
           :number_of_peer_approvals_required,
            to: :challenge, prefix: true, allow_nil: true
  delegate :number_of_peer_approvals_required, to: :challenge
  delegate :points_target, to: :challengeable, prefix: true
  delegate :first_name, :id, to: :user, prefix: true

  def initialize challenge=nil, user=nil
    @challenge = challenge.presence || NoChallenge.new
    @user = user.presence || NoUser.new
  end

  def challengeable
    @_challengeable || challenge.challengeable
  end

  def additional_answer
    ""
  end

  def value_achieved
    nil
  end

  def verified_points
    0
  end

  def points_earned
    0
  end

  def persisted?
    false
  end

  def new_record?
    true
  end

  def status
    return "overdue" if challenge && challenge.required? && !challenge.has_soft_deadline && challenge_due_date_for(user) && challenge_due_date_for(user) < Time.current
    return "pending"
  end

  def find_or_build_peer_review user
    false
  end

  def are_reviews_met?
    false
  end

  def reviewers
    User.none
  end

  def peer_reviews
    PeerReview.none
  end

  def peer_approvals
    PeerReview.none
  end
  
  def peer_denials
    PeerReview.none
  end

  def peer_reviewable_parent
    challenge
  end

  def ready_for_peer_review?
    false
  end
  
  def not_ready_for_peer_review?
    true
  end

  def peers_awaiting_review **options
    nil
  end

  def completed_by_me?
    false
  end
  
  def cache_key
    "no_submission_user_#{ user_id }"
  end
end
