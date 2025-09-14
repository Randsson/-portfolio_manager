class CreateExperiences < ActiveRecord::Migration[8.0]
  def change
    create_table :experiences do |t|
      t.string :company
      t.string :position
      t.date :start_date
      t.date :end_date
      t.text :description
      t.boolean :current
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
