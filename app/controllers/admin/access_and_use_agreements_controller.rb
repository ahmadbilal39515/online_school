class Admin::AccessAndUseAgreementsController < ApplicationController
  before_action :set_school_and_user
  before_action :set_access_and_use_agreement, only: [:new, :create, :show]
  before_action :set_access_and_use_agreement_for_download, only: [:download]

  skip_before_action :set_school_and_user, only: [:download]

  skip_before_action :check_agreement_signed!, only: [:new, :create, :download], raise: false

  helper_method :user, :school

  def new
    @access_and_use_agreement = user.build_access_and_use_agreement
  end

  def create
    @access_and_use_agreement = user.build_access_and_use_agreement(access_and_use_agreement_params)
   
    if @access_and_use_agreement.save
      process_agreement
      handle_successful_save
    else
      handle_failed_save
    end
  end

  def download
    if @access_and_use_agreement&.signed_pdf&.attached?
      redirect_to rails_blob_path(@access_and_use_agreement.signed_pdf, disposition: "attachment")
    else
      redirect_back fallback_location: root_path, alert: "No document available to download."
    end
  end

  private
  
  def set_school_and_user
    school
    user
  end

  def set_access_and_use_agreement
    if params[:id].present?
      @access_and_use_agreement = AccessAndUseAgreement.includes(:user, :school).find(params[:id])
    end
  end

  def set_access_and_use_agreement_for_download
    user = User.find_by(random_id: params[:user_id])
    @access_and_use_agreement = user.access_and_use_agreement
  end

  def access_and_use_agreement_params
    params.require(:access_and_use_agreement).permit(:signature, :signed)
  end

  def process_agreement
    agreement_details = build_agreement_details
    attach_signed_pdf(agreement_details)
    send_signed_document
  end

  def build_agreement_details
    AgreementDetails.new(
      user: user,
      school: school,
      signature: @access_and_use_agreement.signature,
      signed: @access_and_use_agreement.signed
    )
  end

  def attach_signed_pdf(agreement_details)
    @access_and_use_agreement.attach_signed_pdf(agreement_details)
  end

  def send_signed_document
    AccessAndUseAgreementMailer.send_signed_document(@access_and_use_agreement).deliver_now
  end

  def handle_successful_save
    @access_and_use_agreement.update!(signed: true) 
    current_user.reload 
    flash[:show_library_modal] = true
    redirect_to root_path, notice: 'Document signed and email sent successfully.'
  end

  def handle_failed_save
    flash[:alert] = 'Agreement did not save'
    render :new
  end

  def school
    @_school ||= School.find_by!(random_id: params[:school_id])
  end

  def user
    @_user ||= school.users.find_by!(random_id: params[:user_id])
  end
end
