class Scale < ApplicationRecord
  belongs_to :user
  has_many :surveys, dependent: :destroy
  has_many :analysis_reports, dependent: :destroy

  validates :title, presence: true
  validates :doi_code, uniqueness: true, allow_blank: true
end
