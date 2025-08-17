class Progress::TrackerNotesController < ApplicationController
  def create
    @note = find_or_build_note
    @note.update(note_params)

    respond_to do |format|
      format.html { redirect_back fallback_location: current_studio_root_path }
      format.js { render "progress/tracker_notes/create" }
    end
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def find_or_build_note
      note = find_note || TrackerNote.new(note_params.merge({ user_id: user.id }))
      authorize! :update, note
    end

    def find_note
      TrackerNote.find_by(user: user,
        parent_type: note_params[:parent_type], parent_id: note_params[:parent_id],
        category_id: note_params[:category_id], date: note_params[:date] )
    end

    def note_params
      params.require(:tracker_note).permit( :category_id, :content,
        :parent_type, :parent_id, :date )
    end
end
