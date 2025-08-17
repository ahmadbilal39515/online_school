class Rating < ApplicationRecord
  belongs_to :rateable, polymorphic: true, touch: true
  belongs_to :submission, polymorphic: true
  belongs_to :user

  validates :rateable_type, inclusion: { in: ["Challenge", "Badge"] }
  validates :submission_type, inclusion: { in: ["Submission", "BadgeSubmission"] }
  validates :overall, :user, :rateable, :submission, presence: true
  validates :user_id, uniqueness: { scope: [:rateable_id, :rateable_type],
    message: "A rating has already been submitted."
  }

  delegate :first_name, to: :user, prefix: true

  def overall
    super || persisted? && avg_of_deprecated_questions.round
  end

  private

    def avg_of_deprecated_questions
      ratings = [importance, fun, learning].compact
      return nil unless ratings.present?
      ratings.instance_eval { reduce(:+) / size.to_f }
    end
end
