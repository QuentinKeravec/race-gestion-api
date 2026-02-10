class CreateStations < ActiveRecord::Migration[8.1]
  def change
    create_table :stations do |t|
      t.references :race, null: false, foreign_key: true
      t.string :label
      t.decimal :lat, precision: 15, scale: 10, null: false
      t.decimal :lng, precision: 15, scale: 10, null: false
      t.integer :position
      t.decimal :km_mark
      t.text :notes

      t.timestamps
    end
  end
end
