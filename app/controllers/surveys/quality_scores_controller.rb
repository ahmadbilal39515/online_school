class Surveys::QualityScoresController < ApplicationController
  def create
    unsafe_quality_scores_params_hash.map { |qs_params| create_or_update_quality_score( sanitize_quality_score_params(qs_params) )  }
    Submission.create!(user: current_user, challenge: survey_challenge)
    redirect_back fallback_location: current_studio_root_path, notice: "Quality Scores added successfully."
  end

  private

    def unsafe_quality_scores_params_hash
      params.require(:quality_score).to_unsafe_h.map { |k, v| v }
    end

    def sanitize_quality_score_params qs_params
      qs_params.slice(:score, :survey_question_submission_id)
    end

    def create_or_update_quality_score qs_params
      if qs = SurveyQualityScore.find_by(reviewer: current_user, survey_question_submission_id: qs_params[:survey_question_submission_id])
        qs.update_attribute(:score, qs_params[:score])
      else
        SurveyQualityScore.create!(qs_params.merge(reviewer: current_user))
      end
    end

    def survey_challenge
      current_studio.challenges.find_by(random_id: params[:challenge_id])
    end
end
