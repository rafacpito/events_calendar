class User < ApplicationRecord
  has_many :turns, dependent: :destroy

  validates :name, presence: true
  validates :queue_position, presence: true, numericality: { only_integer: true, greater_than: 0 }, uniqueness: true
  validates :skip_count, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
