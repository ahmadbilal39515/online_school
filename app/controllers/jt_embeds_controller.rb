class JtEmbedsController < ApplicationController
  def create
    @jt_embed = JtEmbed.new(params[:link]).call
    respond_to do |format|
      if @jt_embed
        format.json { render json: @jt_embed.to_json }
      else
        format.json { render json: false, status: :unprocessable_entity }
      end
    end
  end
end
