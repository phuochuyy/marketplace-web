class AddTotalAmountCentsToOrders < ActiveRecord::Migration[8.0]
  def change
    add_column :orders, :total_amount_cents, :integer
  end
end
