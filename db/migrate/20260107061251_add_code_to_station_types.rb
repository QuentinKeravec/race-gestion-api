class AddCodeToStationTypes < ActiveRecord::Migration[8.1]
  def change
    add_column :station_types, :code, :string
  end
end
