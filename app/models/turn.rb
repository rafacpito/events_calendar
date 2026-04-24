class Turn < ApplicationRecord
  TYPES = %w[normal override skipped].freeze

  belongs_to :user

  validates :turn_type, presence: true, inclusion: { in: TYPES }
  validates :chosen_at, presence: true
end
