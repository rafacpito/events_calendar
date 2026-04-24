require 'rails_helper'

RSpec.describe User, type: :model do
  describe "validations" do
    it "is valid with valid attributes" do
      user = build(:user)
      expect(user).to be_valid
    end

    it "requires name" do
      expect(build(:user, name: nil)).not_to be_valid
    end

    it "requires queue_position" do
      expect(build(:user, queue_position: nil)).not_to be_valid
    end

    it "requires queue_position to be positive" do
      expect(build(:user, queue_position: 0)).not_to be_valid
    end

    it "requires skip_count to be non-negative" do
      expect(build(:user, skip_count: -1)).not_to be_valid
    end

    it "requires unique queue_position" do
      create(:user, queue_position: 1)
      expect(build(:user, queue_position: 1)).not_to be_valid
    end
  end

  describe "associations" do
    it "has many turns" do
      user = create(:user)
      create(:turn, user: user)
      expect(user.turns.count).to eq(1)
    end
  end
end
