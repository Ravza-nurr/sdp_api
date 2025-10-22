class CreateScales < ActiveRecord::Migration[8.0]
  def change
    create_table :scales do |t|
      t.string :title
      t.text :description
      t.string :version
      t.string :doi_code
      t.string :status
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
