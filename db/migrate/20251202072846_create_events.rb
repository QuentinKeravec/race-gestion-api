class CreateEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :events do |t|
      t.string :label
      t.string :city
      t.boolean :archived
      t.datetime :starts_at
      t.datetime :ends_at

      t.timestamps
    end
  end
end
