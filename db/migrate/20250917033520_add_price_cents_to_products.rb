class AddPriceCentsToProducts < ActiveRecord::Migration[8.0]
  def change
    add_column :products, :price_cents, :integer
  end
end
