class AddApprovedToReviews < ActiveRecord::Migration[8.0]
  def change
    add_column :reviews, :approved, :boolean
  end
end
