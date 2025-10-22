class Response < ApplicationRecord
  belongs_to :survey

  validates :participant_code, presence: true
end
