class AutosaveController < ApplicationController
  skip_before_action :verify_authenticity_token

  def update
    model_class = params[:model].classify.safe_constantize
    return render json: { error: "Invalid model" }, status: :bad_request unless model_class

    record = model_class.find_by(id: params[:record_id])
    return render json: { error: "Record not found" }, status: :not_found unless record

    attribute = params[:attribute]
    value = params[:value]

    unless record.respond_to?(attribute)
      return render json: { error: "Invalid attribute" }, status: :unprocessable_entity
    end

    if record.update(attribute => value)
      head :ok
    else
      render json: { error: "Update failed", messages: record.errors.full_messages }, status: :unprocessable_entity
    end
  end
end