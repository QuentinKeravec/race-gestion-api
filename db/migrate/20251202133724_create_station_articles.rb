class CreateStationArticles < ActiveRecord::Migration[8.1]
  def change
    create_table :station_articles do |t|
      t.references :station, null: false, foreign_key: true
      t.references :article, null: false, foreign_key: true
      t.integer :quantity

      t.timestamps
    end
  end
end
