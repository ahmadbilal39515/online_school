class AccessAndUseAgreement < ApplicationRecord
  belongs_to :user
  has_one_attached :signed_pdf

  delegate :name, to: :user, prefix: true

  validates :user_id, presence: true

  def attach_signed_pdf(agreement_details)
    pdf_content = agreement_details.generate_signed_pdf
    self.signed_pdf.attach(
      io: StringIO.new(pdf_content),
      filename: "signed_#{id}.pdf",
      content_type: 'application/pdf'
    )
  end
end
