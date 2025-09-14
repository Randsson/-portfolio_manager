class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.string :title
      t.text :description
      t.text :technologies
      t.string :github_url
      t.string :live_url
      t.string :image
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
