class SurveyChallengeCloner
  attr_accessor :studio, :challenge, :survey, :challenge_attributes, :challengeable_attributes, :options

  def initialize(studio:, challenge:, challenge_attributes: {}, challengeable_attributes: {}, **options)
    @studio = studio
    @challenge = challenge
    @challenge_attributes = challenge_attributes
    @challengeable_attributes = challengeable_attributes
    @survey = challenge.challengeable
    @options = options
  end

  def clone
    ActiveRecord::Base.transaction do
      new_challenge = studio.create_challenge( build_challengeable, challenge.dup.attributes.merge(modified_challenge_attributes) )
      new_survey = new_challenge.challengeable
      copy_questions(new_survey)
      copy_reviewees(new_survey)
      copy_reviewers(new_challenge)
      copy_quality_scoring(new_survey)
      new_challenge
    end
  end

  private

    def build_challengeable
      new_challengeable = challenge.challengeable.class.new(challenge.challengeable.dup.attributes.merge(modified_challengeable_attributes))
    end

    def modified_challenge_attributes
      default_challenge_attributes.merge(challenge_attributes)
    end

    def modified_challengeable_attributes
      default_challengeable_attributes.merge(challengeable_attributes)
    end

    def default_challenge_attributes
      { clone_source_id: challenge.id, submissions_count: 0, status: "draft" }
    end

    def default_challengeable_attributes
      { closed_at: nil, results_reviewed_at: nil }
    end

    def copy_questions new_survey
      survey.questions.map { |question| question.class.create!(question.dup.attributes.merge({ survey_task: new_survey })) }
    end

    def copy_reviewees new_survey
      survey.reviewee_assignments.map { |reviewee_assignment| reviewee_assignment.class.create!(reviewee_assignment.dup.attributes.merge({ survey_task: new_survey })) }
    end

    def copy_reviewers new_challenge
      challenge.challenge_assignments.map { |challenge_assignment| challenge_assignment.class.create!(challenge_assignment.dup.attributes.merge({ challenge: new_challenge })) }
    end

    def copy_quality_scoring new_survey
      return nil unless survey.has_quality_scoring
      new_quality_scoring_task = survey.quality_scoring_task.class.new(survey.quality_scoring_task.dup.attributes.merge({ survey_task: new_survey, closed_at: nil }))
      new_quality_scoring_challenge = studio.create_challenge( new_quality_scoring_task, survey.quality_scoring_challenge.dup.attributes.merge({ due_date: new_survey.due_date, status: "draft" }) )
      copy_quality_scoring_challenge_assignments(new_quality_scoring_challenge)
    end

    def copy_quality_scoring_challenge_assignments new_quality_scoring_challenge
      survey.quality_scoring_challenge.challenge_assignments.map { |challenge_assignment| challenge_assignment.class.create!(challenge_assignment.dup.attributes.merge({ challenge: new_quality_scoring_challenge })) }
    end
end
