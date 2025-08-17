require 'rails_helper'

RSpec.describe BugReport, type: :model do
  let(:user) { create(:user, :student) }

  describe 'validations' do
    context 'when user is logged in' do
      subject { build(:bug_report, user: user) }
      
      it { should be_valid }
    end

    context 'when user is not logged in' do
      context 'with reporter fields provided' do
        subject do
          build(:bug_report, 
                user: nil,
                reporter_name: 'John Doe',
                reporter_email: 'john@example.com')
        end
        
        it { should be_valid }
      end

      context 'without reporter_email' do
        subject do
          build(:bug_report,
                user: nil,
                reporter_name: 'John Doe',
                reporter_email: nil)
        end

        it 'requires reporter_email when user is not present' do
          expect(subject).not_to be_valid
          expect(subject.errors[:reporter_email]).to include("can't be blank")
        end
      end

      context 'with invalid email format' do
        subject do
          build(:bug_report,
                user: nil,
                reporter_name: 'John Doe',
                reporter_email: 'invalid-email')
        end

        it 'validates email format for reporter_email' do
          expect(subject).not_to be_valid
          expect(subject.errors[:reporter_email]).to include('must be a valid email address')
        end
      end

      context 'with valid email format' do
        subject do
          build(:bug_report,
                user: nil,
                reporter_name: 'John Doe',
                reporter_email: 'valid@example.com')
        end

        it { should be_valid }
      end
    end
  end

  describe 'when user is present' do
    let(:bug_report) { create(:bug_report, user: user) }

    it 'does not require reporter fields' do
      bug_report.reporter_name = nil
      bug_report.reporter_email = nil
      
      expect(bug_report).to be_valid
    end
  end

  describe 'associations' do
    it { should belong_to(:user).optional }
  end

  describe 'bug_type field' do
    it 'accepts valid bug types' do
      %w[bug feature other].each do |type|
        bug_report = build(:bug_report, bug_type: type)
        expect(bug_report).to be_valid
      end
    end
  end
end 
