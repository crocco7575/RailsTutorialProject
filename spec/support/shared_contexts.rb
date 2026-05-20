RSpec.shared_context 'signed_in_user' do
  let(:user) { create(:user) }

  before do
    visit "/test/sign_in/#{user.id}"
  end
end

RSpec.shared_context 'with product' do
  let!(:product) { create(:product) }
end

RSpec.shared_context 'signed_in_admin' do
  let(:admin) { create(:user, :admin) }

  before do
    visit "/test/sign_in/#{admin.id}"
  end
end
