class BadgeFacade
  attr_reader :user, :badge, :current_user

  delegate :first_name, :name, to: :user, prefix: true
  delegate :name, :description, :milestones, :category_name, :requirements,
           :approval_process, :number_of_peer_approvals_required,
           :image, :can_have_submission_content, 
            to: :badge, prefix: true
  delegate :due_date, :type, to: :challenge
  delegate :full_status, :find_or_build_peer_review, :progress, to: :badge_assignment
  delegate :status_changed_at, :approver, :approver_name, :reviewers,
           :approvers, :deniers, :submitted?, :is_extra?, :earned?, :in_review?, :in_progress?,
            to: :badge_assignment, prefix: true
  delegate :find_or_build_peer_review, :peer_approvals, to: :badge_assignment
  delegate :status_changed_at, to: :peer_review, prefix: true

  def initialize badge, user, current_user=nil
    @badge = badge
    @user = user
    @current_user = current_user
  end

  def submission_status_for challenge
    submission_for(challenge).status
  end

  def submission_for challenge
    submissions.detect { |s| s.challenge_id == challenge.challenge_id } || NoSubmission.new(challenge.challenge)
  end

  def badge_assignment
    @_badge_assignment ||= ( badge.assignments.find_by(badge_plan: user.badge_plans) || NoBadgeAssignment.new(badge: badge, user: user) )
  end

  def submission
    badge_assignment.submission || badge_assignment.build_submission
  end

  private

    def submissions
      @_submissions ||= Submission.where(user: user, challenge: badge.active_challenges).includes(challenge: :challengeable)
    end
end
