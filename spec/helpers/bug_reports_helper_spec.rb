require 'rails_helper'

RSpec.describe BugReportsHelper, type: :helper do
  let(:user) { create(:user, :student) }
  let(:bug_report_with_user) { create(:bug_report, user: user) }
  let(:bug_report_without_user) { create(:bug_report, :with_reporter) }
  let(:bug_report_without_name) { create(:bug_report, :anonymous) }

  describe '#reporter_name' do
    context 'when bug report has a logged-in user' do
      it 'returns user name' do
        bug_report_with_user.user = user
        result = helper.reporter_name(bug_report_with_user)
        expect(result).to eq(user.name)
      end

      it 'falls back to reporter name when user name is nil' do
        bug_report = BugReport.new(
          bug_type: 'bug',
          description: 'Test',
          url: 'http://example.com',
          user: user,
          reporter_name: 'Fallback Name'
        )

        allow(user).to receive(:name).and_return(nil)

        result = helper.reporter_name(bug_report)
        expect(result).to eq('Fallback Name')
      end
    end

    context 'when bug report is from logged-out user' do
      it 'returns reporter name' do
        result = helper.reporter_name(bug_report_without_user)
        expect(result).to eq(bug_report_without_user.reporter_name)
      end

      it 'handles nil reporter name gracefully' do
        bug_report_without_user.reporter_name = nil
        result = helper.reporter_name(bug_report_without_user)
        expect(result).to be_nil
      end
    end
  end

  describe '#reporter_email' do
    context 'when bug report has a logged-in user' do
      it 'returns user email' do
        bug_report_with_user.user = user
        result = helper.reporter_email(bug_report_with_user)
        expect(result).to eq(user.email)
      end

      it 'falls back to reporter email when user email is nil' do
        bug_report = BugReport.new(
          bug_type: 'bug',
          description: 'Test',
          url: 'http://example.com',
          user: user,
          reporter_email: 'fallback@example.com'
        )

        allow(user).to receive(:email).and_return(nil)

        result = helper.reporter_email(bug_report)
        expect(result).to eq('fallback@example.com')
      end
    end

    context 'when bug report is from logged-out user' do
      it 'returns reporter email' do
        result = helper.reporter_email(bug_report_without_user)
        expect(result).to eq(bug_report_without_user.reporter_email)
      end

      it 'handles nil reporter email gracefully' do
        bug_report_without_user.reporter_email = nil
        result = helper.reporter_email(bug_report_without_user)
        expect(result).to be_nil
      end
    end
  end
end 
