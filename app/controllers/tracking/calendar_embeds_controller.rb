class Tracking::CalendarEmbedsController < TrackingController
  def show
  end

  def update
    current_studio.update_attribute(:calendar_embed_code, params[:calendar][:embed_code])
    redirect_to [current_school, current_studio, :tracking, :calendar_embed], notice: "Calendar Embed saved successfully."
  end
end
