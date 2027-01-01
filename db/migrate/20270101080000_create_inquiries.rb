class CreateInquiries < ActiveRecord::Migration[8.1]
  def change
    create_table :inquiries do |t|
      t.string :name, null: false, limit: 120
      t.string :company_name, limit: 150
      t.string :mobile, null: false, limit: 30
      t.string :email, null: false, limit: 150
      t.string :product, null: false, limit: 150
      t.string :quantity, limit: 100
      t.text :message, null: false

      t.timestamps
    end

    add_index :inquiries, :created_at
    add_index :inquiries, :email
  end
end
