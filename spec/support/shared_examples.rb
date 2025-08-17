# Shared examples for testing model validations
RSpec.shared_examples 'a model with standard validations' do |required_fields|
  required_fields.each do |field|
    it { should validate_presence_of(field) }
  end
end

# Shared examples for testing archivable models
RSpec.shared_examples 'an archivable model' do
  describe 'archiving' do
    it 'has an archived_at field' do
      expect(subject).to respond_to(:archived_at)
    end

    it 'can be archived' do
      subject.save! if subject.new_record?
      expect { subject.update!(archived_at: Time.current) }.not_to raise_error
    end
  end
end

# Shared examples for testing user authentication requirements
RSpec.shared_examples 'requires authentication' do |method, path, params = {}|
  context 'when user is not logged in' do
    it 'redirects to login' do
      send(method, path, params: params)
      expect(response).to redirect_to('/auth/auth0')
    end
  end
end

# Shared examples for testing admin authorization
RSpec.shared_examples 'requires admin authorization' do |method, path, params = {}|
  let(:regular_user) { create(:user, :student) }

  context 'when user is not an admin' do
    before { log_in_as(regular_user) }

    it 'denies access' do
      send(method, path, params: params)
      expect(response).to have_http_status(:forbidden)
    end
  end
end

# Shared examples for testing model associations
RSpec.shared_examples 'has user association' do
  it { should belong_to(:user) }
  
  describe 'user association' do
    let(:user) { create(:user) }
    
    it 'can be assigned a user' do
      subject.user = user
      expect(subject.user).to eq(user)
    end
  end
end 
