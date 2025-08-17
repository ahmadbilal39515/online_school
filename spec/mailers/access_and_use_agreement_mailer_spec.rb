# frozen_string_literal: true

require 'rails_helper'

RSpec.describe AccessAndUseAgreementMailer, type: :mailer do
  describe '#send_signed_document' do
    it 'sends signed document email' do
      user = create(:user, :student)
      agreement = create(:access_and_use_agreement, user: user)

      mail = AccessAndUseAgreementMailer.send_signed_document(agreement)
      
      expect(mail.subject).to eq('Your Signed Access and Use Agreement')
      expect(mail.to).to eq([user.email])
      expect(mail.from).to eq(['no-reply+journey@actonacademy.org'])
      expect(mail.body.encoded).to match('Hi')
    end
  end
end
