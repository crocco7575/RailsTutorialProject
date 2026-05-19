require 'rails_helper'

RSpec.describe Wishlist, type: :model do
  context 'learning lesson part one - raw rspec' do 
    describe "validations" do

      it "is invalid without a name" do
        wishlist = Wishlist.new(name: nil)
        wishlist.valid? # Trigger the validation check
        
        expect(wishlist.errors[:name]).to include("can't be blank")
      end

      context 'given a user exists' do 
        let(:user) { User.create!(first_name: "Test", 
                          last_name: "User",
                          email_address: "test@example.com",
                          password: "password",
                          password_confirmation: "password") }

        it 'validates a unique name' do
          Wishlist.create!(name: "List1", user: user)
          wishlist = Wishlist.new(name: "List1")
          wishlist.valid? # Trigger the validation check
          
          expect(wishlist.errors[:name]).to include("has already been taken")
        end 

        it "is valid with a name" do
          wishlist = Wishlist.create!(name: "List1", user: user)
          expect(wishlist).to be_valid
        end
      end
    end

    describe '#wishlist_presentation_name' do
        let(:user) { User.create!(first_name: "Test", 
                          last_name: "User",
                          email_address: "test@example.com",
                          password: "password",
                          password_confirmation: "password") }
            
      it 'concatenates the users name and the wishlist name' do
        wishlist = Wishlist.new(name: "List1", user: user)
        expect(wishlist.wishlist_presentation_name).to eq("Test User - List1")
      end
    end
  end

  context 'learning lesson part two - using shoulda matchers' do
    describe "validations" do
      subject { Wishlist.new(name: "List1", user: User.new) }
      # replaces is invalid without a name & is valid with a name
      it { should validate_presence_of(:name) }
      # replaces validates a unique name
      it { should validate_uniqueness_of(:name) }
      # replaces belongs_to :user
      it {should belong_to(:user)}
    end
  end

  context 'learning lesson part three - using factories via factorybot to dry up code more' do
    subject (:wishlist) { create :wishlist }

    describe "validations using factory bot" do
      
      # replaces is invalid without a name & is valid with a name
      it { should validate_presence_of(:name) }
      # replaces validates a unique name
      it { should validate_uniqueness_of(:name) }
      # replaces belongs_to :user
      it {should belong_to(:user)}
    end

    context 'given a wishlist exists' do
      describe '#wishlist_presentation_name' do
        it 'concatenates the users name and the wishlist name' do
          expect(wishlist.wishlist_presentation_name).to eq("#{wishlist.user.first_name} #{wishlist.user.last_name} - #{wishlist.name}")
        end
      end
        
    end 

  end



end