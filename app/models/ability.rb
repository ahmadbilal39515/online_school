class Ability
  include CanCan::Ability

  def initialize(user)
    alias_action :create, :read, :update, :destroy, to: :crud

    user ||= NoUser.new

    can :edit, Challenge, creator_id: user.id, locked?: false
    can [:create, :edit, :update], Submission, user_id: user.id, locked?: false, challenge: { status: "published" }
    cannot [:edit, :update, :destroy], Submission, challenge: { challengeable_type: ["MentorMessageTask"] }
    cannot [:edit], Submission, challenge: { challengeable_type: ["SurveyTask"], can_have_points_claimed: false }
    cannot [:destroy], Submission, challenge: { challengeable_type: ["SurveyTask", "QualityScoringTask"] }
    can [:create, :edit, :update], BadgeSubmission, badge_assignment: { badge_plan: { user_id: user.id } }
    can [:update, :create], DonutPoint, user_id: user.id, locked?: false
    can [:edit, :update], TrackerNote, user_id: user.id, locked?: false
    can [:show], ChallengeFacade, challenge: { published?: true }
    cannot [:show], ChallengeFacade, type: "SurveyTask"
    can [:show], ChallengeFacade, type: "SurveyTask", user_id: user.id

    can [:create, :edit, :update], BadgePlan, user_id: user.id, locked?: false
    can [:create, :edit, :update], BadgeAssignment, badge_plan: { user_id: user.id, locked?: false }
    can [:destroy], BadgeAssignment, is_removable?: true, badge_plan: { user_id: user.id, locked?: false }
    can [:update], TrackerFacade, user_id: user.id, locked?: false
    can [:submit_for_review], BadgeAssignment, badge_plan: { user_id: user.id }, status: ["in_progress", "denied"]

    can [:undo], CashTransaction, from_id: user.id, undone_at: nil, locked?: false
    can [:appeal], CashTransaction, to_id: user.id, undone_at: nil, locked?: false
    can [:review], CashAppeal, status: "in_review", cash_transaction: { undone_at: nil, studio: { council_memberships: { user_id: user.id } } }
    cannot [:review], CashAppeal, cash_transaction: { to_id: user.id }
    cannot [:review], CashAppeal, user_id: user.id

    can [:read], Post, post_board: { studio_id: user.studio_ids }, published?: true
    can [:create], Post, post_board: { studio: { can_students_post_on_post_boards: true }  }
    can [:edit, :update, :destroy], Post, { creator_id: user.id }
    can [:create], CashReset, studio: { council_members: { id: user.id } }

    can :create, Comment, commentable: { studio: { id: user.studio_ids, where_can_students_comment: "everywhere" } }
    can :create, Comment, commentable: { studio: { id: user.studio_ids, where_can_students_comment: "own_work" } }, host: user
    cannot :create, Comment, commentable: { studio: { where_can_students_comment: "nowhere" } }
    can [:edit, :update], Comment, user_id: user.id
    can [:show, :accept], MentorInvite, status: "sent"

    can :create, Rating
    can [:edit, :update, :destroy], Rating, user_id: user.id

    can [:edit, :update], SurveyRevieweeSubmission, reviewer_id: user.id, published?: false
    can :manage, Mentorship, mentee_id: user.id

    if user.can_edit_history
      can [:edit, :update, :create], [Submission, DonutPoint], user_id: user.id
      can [:edit, :update, :create], [Challenge], creator_id: user.id
      can [:edit, :update], TrackerNote, user_id: user.id
    end

    if user.admin_role?
      can [:show], ChallengeFacade
      can [:destroy], Challenge
      can [:destroy], Submission
      cannot [:destroy], Submission, challenge: { challengeable_type: ["SurveyTask", "QualityScoringTask"] }
      can [:undo], Submission, challenge: { challengeable_type: ["SurveyTask"] }, challengeable: { open?: true }
      can [:destroy], BadgeSubmission
      can [:create], CashReset
      can [:lock_unlock], BadgePlan
      can [:lock_unlock_history], User
      can [:update_council_membership], User
      can [:review], BadgeAssignment
      can [:set_to_transfer], BadgeAssignment, transfer?: false, is_placeholder?: false
      can [:edit], Challenge, challengeable_type: ["BadgeTask", "OneOffTask", "Launch", "Close"]
      can [:undo], CashTransaction, undone_at: nil
      can [:destroy], CashTransaction, undone?: true
      can [:review], CashAppeal, status: "in_review", cash_transaction: { undone_at: nil }
      can [:manage], PostBoard
      can [:crud, :pin], Post
      can :read_mentor_notes, Message
      can [:create, :destroy], Comment
      can :manage, Mentorship
    end

    if user.student?
      can [:create], PeerReview, peer_reviewable: { persisted?: true, ready_for_peer_review?: true }
      cannot [:create], PeerReview, peer_reviewable: { reviewee: { id: user.id } }
    end

    if user.guide?
      can :crud, User, school_enrollments: { school_id: user.school_ids }, role: "student"
    end

    if user.mentor?
      can :read_mentor_notes, Message
      can :create, Comment, host_id: user.mentee_ids
    end

    if user.school_admin?
      can :crud, User, school_enrollments: { school_id: user.school_ids }, role: ["student", "guide", "school_admin"]
      can :crud, School, school_enrollments: { user_id: user.id }
      can :crud, Studio, school_id: user.school_ids
    end

    if user.super_admin?
      can :crud, User
      can :see_all_network, User
      can :crud, School
      can :crud, Studio
    end

    cannot :archive, User, id: user.id
  end
end
