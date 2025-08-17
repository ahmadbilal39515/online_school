class SurveyStudioReport
  attr_reader :studio, :survey

  delegate :name, to: :survey, prefix: true
  delegate :participants, :all_potential_reviewees, to: :survey

  def initialize studio:, survey:
    @studio = studio
    @survey = survey
  end

  def active?
    survey.results_published?
  end

  def students
    studio.students.alphabetically
  end

  def avg_rating_per_potential_reviewee
    all_potential_reviewees.map { |student| { y: survey.avg_rating_received_for(student), answer_size: survey.distributable_answers_for(student).size } }
  end

  def avg_rating_per_potential_reviewee_per_question
    survey.questions.map { |question|
      { name: question.content, data: all_potential_reviewees.map { |user| { y: (question.avg_rating_received_for(user: user).presence || 0), answer_size: question.distributable_answers_for(user: user).size } } }
    }.push(
      { name: "Combined (Average)", data: avg_rating_per_potential_reviewee }
    )
  end

  def reviews_written_per_student
    students.map { |student| survey.reviews_written_by(student).size }
  end

  def reviews_received_per_student
    students.map { |student| -(survey.reviews_received_for(student).size) }
  end

  def sum_quality_score_written_by_user
    students.map { |student| survey.sum_quality_score_for(student).presence || 0 }
  end
end
