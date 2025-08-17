require 'rails_helper'

RSpec.describe User, type: :model do
  describe '#create_and_add_to_auth0' do
    let(:user) { build(:user, :mentor, role: 'super_admin') }
    let(:school) { create(:school) }

    context 'when Auth0 API call succeeds' do
      it 'creates a user and school enrollment' do
        auth0_response = double('auth0_response', parsed_response: { 'user_id' => 'auth0|123456' })

        with_stubbed_auth0(auth0_response) do
          Current.school = school

          result = user.create_and_add_to_auth0(
            school: school,
            password: 'securepassword',
            role: 'school_admin'
          )

          expect(result).to be_truthy
          user.reload
          expect(user.auth0_uid).to eq('auth0|123456')
          expect(user).to be_persisted

          enrollment = SchoolEnrollment.find_by(user: user, school: school)
          expect(enrollment).to be_present
          expect(enrollment.role).to eq('school_admin')
        end
      end
    end

    context 'when Auth0 API returns an error' do
      it 'does not create user or enrollment' do
        user = build(:user, :student)
        auth0_response = double('auth0_response', parsed_response: {
          'error' => 'invalid_request',
          'message' => 'Email already exists'
        })

        with_stubbed_auth0(auth0_response) do
          Current.school = school

          result = user.create_and_add_to_auth0(
            school: school,
            password: 'securepassword',
            role: 'school_admin'
          )

          expect(result).to be_falsy
          expect(user.errors[:base]).to include('Email already exists')
          expect(SchoolEnrollment.find_by(user: user, school: school)).to be_nil
        end
      end
    end
  end

  private

  def stub_credentials
    double('credentials').tap do |mock|
      allow(mock).to receive(:dig) do |*args|
        case args
        when [Rails.env.to_sym, :auth0, :domain] 
          'test.auth0.domain'
        end
      end
    end
  end

  def with_stubbed_auth0(response, &block)
    allow(Rails.application).to receive(:credentials).and_return(stub_credentials)
    
    auth0_api = instance_double('Auth0Api')
    allow(auth0_api).to receive(:create_user).and_return(response)
    allow(Auth0Api).to receive(:new).and_return(auth0_api)
    
    yield
  end
end 
