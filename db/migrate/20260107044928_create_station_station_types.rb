class CreateStationStationTypes < ActiveRecord::Migration[8.1]
  def change
    create_table :station_station_types do |t|
      t.references :station, null: false, foreign_key: true
      t.references :station_type, null: false, foreign_key: true

      t.timestamps
    end
  end
end
