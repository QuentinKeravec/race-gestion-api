class AddRouteGeometryToRaces < ActiveRecord::Migration[8.1]
  def change
    add_column :races, :route_geometry, :json
  end
end
