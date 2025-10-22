class User < ApplicationRecord
  has_many :scales, dependent: :destroy
  has_many :surveys, dependent: :destroy
  has_many :analysis_reports, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :role, inclusion: { in: %w[admin researcher student clinician] }

  def create_scale(title:, description:)
    scales.create(title:, description:)
  end
end
