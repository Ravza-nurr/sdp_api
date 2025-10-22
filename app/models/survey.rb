class Survey < ApplicationRecord
  belongs_to :user
  belongs_to :scale
  has_many :responses, dependent: :destroy

  validates :title, presence: true
end
