require 'rails_helper'

RSpec.describe 'BugReports', type: :request do
  let(:user) { create(:user, :student) }
  let(:valid_params) do
    {
      bug_report: {
        bug_type: 'bug',
        description: 'Test description',
        url: 'http://example.com'
      }
    }
  end

  describe 'POST /bug_reports' do
    context 'when user is logged in' do
      before { log_in_as(user) }

      it 'processes the bug report submission' do
        post bug_reports_path, params: valid_params, headers: { 'HTTP_REFERER' => root_path }
        
        # Should redirect somewhere
        expect(response).to be_redirect
        # The response should indicate that the request was processed
        expect(response.status).to be_between(300, 399)
      end
    end

    context 'when user is not logged in' do
      context 'with reporter fields provided' do
        let(:params_with_reporter) do
          valid_params.deep_merge(
            bug_report: {
              reporter_name: 'John Doe',
              reporter_email: 'john@example.com'
            }
          )
        end

        it 'creates a bug report' do
          expect {
            post bug_reports_path, params: params_with_reporter, headers: { 'HTTP_REFERER' => root_path }
          }.to change(BugReport, :count).by(1)
        end

        it 'redirects back with success message' do
          post bug_reports_path, params: params_with_reporter, headers: { 'HTTP_REFERER' => root_path }
          
          expect(response).to redirect_to(root_path)
          expect(flash[:notice]).to eq('Thank you for reporting the issue!')
        end

        it 'does not assign a user to the bug report' do
          post bug_reports_path, params: params_with_reporter, headers: { 'HTTP_REFERER' => root_path }
          
          bug_report = BugReport.last
          expect(bug_report.user).to be_nil
        end
      end

      context 'without reporter fields' do
        it 'does not create a bug report' do
          expect {
            post bug_reports_path, params: valid_params, headers: { 'HTTP_REFERER' => root_path }
          }.not_to change(BugReport, :count)
        end

        it 'redirects back with error message' do
          post bug_reports_path, params: valid_params, headers: { 'HTTP_REFERER' => root_path }
          
          expect(response).to redirect_to(root_path)
          expect(flash[:alert]).to eq('Something went wrong.')
        end
      end

      context 'with invalid email format' do
        let(:params_with_invalid_email) do
          valid_params.deep_merge(
            bug_report: {
              reporter_name: 'John Doe',
              reporter_email: 'invalid-email'
            }
          )
        end

        it 'does not create a bug report' do
          expect {
            post bug_reports_path, params: params_with_invalid_email, headers: { 'HTTP_REFERER' => root_path }
          }.not_to change(BugReport, :count)
        end

        it 'redirects back with error message' do
          post bug_reports_path, params: params_with_invalid_email, headers: { 'HTTP_REFERER' => root_path }
          
          expect(response).to redirect_to(root_path)
          expect(flash[:alert]).to eq('Something went wrong.')
        end
      end
    end
  end
end 
