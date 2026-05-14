class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :title
      t.string :url
      t.string :github_url
      t.boolean :featured
      t.integer :position

      t.timestamps
    end
  end
end
