# frozen_string_literal: true

require 'rails_helper'

RSpec.describe BugReportMailer, type: :mailer do
  describe '#bug_report_email' do
    context 'with logged-in user' do
      it 'sends bug report email' do
        user = create(:user, :student)
        bug_report = create(:bug_report, user: user)
        ENV['BUG_REPORT_EMAILS'] = 'test1@example.com,test2@example.com'

        mail = BugReportMailer.bug_report_email(bug_report)

        expect(mail.subject).to eq('[Bug Report] Bug Submitted')
        expect(mail.to).to eq(['test1@example.com', 'test2@example.com'])
        expect(mail.from).to eq(['no-reply+journey@actonacademy.org'])
        expect(mail.body.encoded).to match('Submitted by:')
        expect(mail.body.encoded).to match('New Bug')
      end
    end

    context 'with logged-out user (with name)' do
      it 'sends bug report email' do
        bug_report = create(:bug_report, :with_reporter)
        ENV['BUG_REPORT_EMAILS'] = 'test1@example.com,test2@example.com'

        mail = BugReportMailer.bug_report_email(bug_report)

        expect(mail.subject).to eq('[Bug Report] Bug Submitted')
        expect(mail.to).to eq(['test1@example.com', 'test2@example.com'])
        expect(mail.from).to eq(['no-reply+journey@actonacademy.org'])
        expect(mail.body.encoded).to match('Submitted by:')
        expect(mail.body.encoded).to match(bug_report.reporter_name)
      end
    end

    context 'with logged-out user (anonymous)' do
      it 'sends bug report email' do
        bug_report = create(:bug_report, :anonymous)
        ENV['BUG_REPORT_EMAILS'] = 'test1@example.com'

        mail = BugReportMailer.bug_report_email(bug_report)

        expect(mail.subject).to eq('[Bug Report] Bug Submitted')
        expect(mail.to).to eq(['test1@example.com'])
        expect(mail.from).to eq(['no-reply+journey@actonacademy.org'])
        expect(mail.body.encoded).to match('Submitted by:')
        # Just check that email is present, not specific anonymous text
        expect(mail.body.encoded).to match('Email:')
      end
    end
  end
end
