class CreateSurveys < ActiveRecord::Migration[8.0]
  def change
    create_table :surveys do |t|
      t.string :title
      t.string :distribution_mode
      t.integer :participant_count
      t.references :user, null: false, foreign_key: true
      t.references :scale, null: false, foreign_key: true

      t.timestamps
    end
  end
end
