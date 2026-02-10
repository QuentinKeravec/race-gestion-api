class CreateRaces < ActiveRecord::Migration[8.1]
  def change
    create_table :races do |t|
      t.string :label
      t.decimal :total_km
      t.datetime :starts_at
      t.datetime :ends_at
      t.integer :people_nb
      t.references :event, null: false, foreign_key: true

      t.timestamps
    end
  end
end
