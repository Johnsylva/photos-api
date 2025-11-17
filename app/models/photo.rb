class Photo < ApplicationRecord
  validates :name, presence: true
end
