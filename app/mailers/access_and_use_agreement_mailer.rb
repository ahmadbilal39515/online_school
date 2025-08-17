class AccessAndUseAgreementMailer < ApplicationMailer
  def send_signed_document(access_and_use_agreement)
    @access_and_use_agreement = access_and_use_agreement

    attach_signed_pdf if @access_and_use_agreement.signed_pdf.attached?

    mail(
      to: recipient_email,
      subject: email_subject,
      template_path: 'admin/access_and_use_agreement_mailer',
      template_name: 'send_signed_document'
    )
  end

  private

  def attach_signed_pdf
    attachments["signed_#{@access_and_use_agreement.id}.pdf"] = @access_and_use_agreement.signed_pdf.download
  end

  def recipient_email
    @access_and_use_agreement.user.email
  end

  def email_subject
    'Your Signed Access and Use Agreement'
  end
end