class CreateDigitalFiles < ActiveRecord::Migration[8.0]
  def change
    create_table :digital_files do |t|
      t.references :product, null: false, foreign_key: true
      t.string :file_name
      t.string :file_path
      t.integer :file_size
      t.string :file_type

      t.timestamps
    end
  end
end
