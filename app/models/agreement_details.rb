require 'ostruct'

class AgreementDetails
  attr_reader :user, :school, :signature, :signed

  def initialize(user:, school:, signature:, signed:)
    @user = user
    @school = school
    @signature = signature
    @signed = signed
  end

  def generate_signed_pdf
    agreement_text = render_agreement_text
    pdf_content = PdfGenerator.generate_pdf(agreement_text, encoding: 'UTF-8')
    pdf_content
  end

  def render_agreement_text
    locals = prepare_locals
    agreement_text = render_partial('admin/access_and_use_agreements/agreement_text', locals)
    signature_section = render_partial('admin/access_and_use_agreements/signature_section', locals)
    combine_agreement_and_signature(agreement_text, signature_section)
  end

  private

  def prepare_locals
    {
       user: user || OpenStruct.new(name: 'N/A'),
       school: school || OpenStruct.new(name: 'N/A'),
       signature: signature || '',
       signed: signed || false
    }
   end

  def render_partial(partial, locals)
    ApplicationController.render(partial: partial, locals: locals)
  end

  def combine_agreement_and_signature(agreement_text, signature_section)
    "#{agreement_text}#{signature_section}"
  end
end