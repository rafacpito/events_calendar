require 'rails_helper'

RSpec.describe Turn, type: :model do
  describe "validations" do
    it "is valid with valid attributes" do
      expect(build(:turn)).to be_valid
    end

    it "requires turn_type" do
      expect(build(:turn, turn_type: nil)).not_to be_valid
    end

    it "requires turn_type to be a valid value" do
      expect(build(:turn, turn_type: "invalid")).not_to be_valid
    end

    it "requires chosen_at" do
      expect(build(:turn, chosen_at: nil)).not_to be_valid
    end

    it "requires user" do
      expect(build(:turn, user: nil)).not_to be_valid
    end
  end
end
