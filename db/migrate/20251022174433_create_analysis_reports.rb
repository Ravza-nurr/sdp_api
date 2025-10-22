class CreateAnalysisReports < ActiveRecord::Migration[8.0]
  def change
    create_table :analysis_reports do |t|
      t.string :report_type
      t.text :result_json
      t.references :scale, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
