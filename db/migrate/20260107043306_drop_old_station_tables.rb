class DropOldStationTables < ActiveRecord::Migration[7.1]
  def change
    drop_table :race_stations, if_exists: true
    drop_table :station_station_types, if_exists: true
    drop_table :station_types, if_exists: true
    drop_table :stations, if_exists: true
  end
end
