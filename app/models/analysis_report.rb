class AnalysisReport < ApplicationRecord
  belongs_to :scale
  belongs_to :user

  validates :report_type, presence: true
end
