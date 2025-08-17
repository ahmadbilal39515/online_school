class AttachmentsController < ApplicationController
  def create
    @attachment = Attachment.new(attachment_params)
    @attachment.save!
    respond_to do |format|
      format.json { render json: url_for(@attachment.content).to_json }
    end
  end

  private

    def attachment_params
      params.require(:attachment).permit(:content).merge({
        school: current_school, user: current_user
      })
    end
end