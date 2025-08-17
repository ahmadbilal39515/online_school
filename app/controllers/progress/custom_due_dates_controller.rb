class Progress::CustomDueDatesController < ApplicationController
  def create
    @custom_due_date = challenge.custom_due_dates.build(due_date: due_date, user: user)
    @custom_due_date.save
    redirect_back fallback_location: [current_school, current_studio, :progress, user, challenge]
  end

  def destroy
    if @custom_due_date = CustomDueDate.find_by(id: params[:id], user: user)
      @custom_due_date.destroy!
    end
    redirect_back fallback_location: [current_school, current_studio, :progress, user, challenge]
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def challenge
      @_challenge ||= Challenge.find_by(random_id: params[:challenge_id])
    end

    def custom_due_date_params
      params.require(:custom_due_date).permit(:due_date, :due_date_time)
    end

    def due_date
      if custom_due_date_params[:due_date]
        return nil if custom_due_date_params[:due_date] == ""
        DueDateParser.new(custom_due_date_params).parse
      end
    end
end
