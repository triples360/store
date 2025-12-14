class CreateSubscribers < ActiveRecord::Migration[8.1]
  def change
    create_table :subscribers do |t|
      # Note null: false ensures that the product_id cannot be null, enforcing the association.
      # foreign_key: true adds a foreign key constraint at the database level for data integrity.
      t.belongs_to :product, null: false, foreign_key: true
      t.string :email

      t.timestamps
    end
  end
end
