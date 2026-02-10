class CreateArticlePackings < ActiveRecord::Migration[8.1]
  def change
    create_table :article_packings do |t|
      t.string :label

      t.timestamps
    end
  end
end
