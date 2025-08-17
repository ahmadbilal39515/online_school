module Tracking
    class ClosesController < TrackingController
      before_action :set_close, only: [:update, :edit, :show]
  
      def create
        @close = milestone.closes.build(close_params)
        update_close_associations
  
        if @close.valid?
          if current_studio.create_challenge(@close, challenge_params.merge({ parent: milestone }))
            redirect_back fallback_location: current_studio_root_path, notice: "Close added successfully"
          else
            render :new
          end
        else
          render :new, alert: "There was an error creating the close"
        end
      end
  
      def show
        challenge_facade = ChallengeFacade.new(params[:id], current_school, current_studio)
        @close = challenge_facade.challengeable 
      end
  
      def edit
      end
  
      def update
        update_close_associations
        current_studio.update_challenge @close, close_params, challenge_params
        redirect_to school_studio_tracking_challenge_path(current_school, current_studio, @close)
      end
  
      private
  
      def badge
        @_badge ||= current_studio.badges.find_by(id: form_params[:badge])
      end
  
      def milestone
        return unless badge
        badge.milestones.active.last || badge.milestones.create(name: "First Milestone")
      end
  
      def update_close_associations
        return unless params[:close]
  
        tags = params[:close][:tags] || []
        new_tags = @close.update_tags(tags)
        params[:close][:tags] = new_tags
  
        @close.update_intent(:raise, params[:close][:raise_intent])
        @close.update_intent(:inspire, params[:close][:inspire_intent])
      end
  
      def set_close
        challenge = current_studio.challenges.find_by(random_id: params[:id])
        @close = challenge.challengeable
      end
  
      def form_params
        params.require(:close).permit(
          :name, :can_have_custom_due_dates, :due_date, :due_date_time,
          :required, :status, :is_rateable, 
          :number_of_peer_approvals_required, :description,
          :can_have_points_claimed, :points_target, :points_instructions,
          :guide_notes, :has_soft_deadline, :can_have_submission_content,
          :quick_link, :category_id, :raise_intent, :inspire_intent, :milestone_id, :position, :mentor_notes, tags: []
        )
      end
  
      def close_params
        c_params = form_params.slice(
          :name, :description, :points_instructions, :points_target,
          :position, :category_id
        )
  
        c_params[:tag_ids] = form_params[:tags].reject { |id| id.to_i == 0 } if form_params[:tags].present?
        c_params = c_params.merge({ milestone_id: milestone.id }) if milestone.present?
  
        c_params[:raise_intent] = SpeechIntent.find_or_create_by(intentable_type: "Close", intent_type: "raise") if form_params[:raise_intent].present?
        c_params[:inspire_intent] = SpeechIntent.find_or_create_by(intentable_type: "Close", intent_type: "inspire") if form_params[:inspire_intent].present?
  
        c_params
      end
  
      def challenge_params
        c_params = form_params.slice(
          :required, :status, :can_have_custom_due_dates, :can_have_points_claimed,
          :is_rateable, :guide_notes, :mentor_notes, :number_of_peer_approvals_required,
          :has_soft_deadline, :quick_link, :can_have_submission_content
        )
  
        c_params[:due_date] = due_date if form_params[:due_date].present?
        c_params[:parent] = milestone if milestone.present?
        c_params[:scheduled_day] = params.dig(:challenge, :scheduled_day) if params[:challenge].present?

        if params[:dueDateRadios] == "auto_schedule"
          c_params[:scheduled_day] = params.dig(:challenge, :scheduled_day)
        else
          c_params[:scheduled_day] = nil
        end
  
        c_params
      end
  
      def due_date
        return nil unless form_params[:due_date]
        return nil if form_params[:due_date] == ""
        DueDateParser.new(form_params).parse
      end
    end
  end