class BadgeMgmt::SortingController < BadgeMgmtController
  def update
    challenge = Challenge.find_by(random_id: params[:id])

    result = UpdateChallengePositionService.call(
      challenge,
      params[challenge.challengeable_type.underscore]
    )

    if result.valid?
      render json: {
        message: result.data[:message],
        milestone_count: result.data[:milestone_count]
      }, status: result.status
    else
      render json: { message: result.data[:error] }, status: result.status
    end
  end
end
