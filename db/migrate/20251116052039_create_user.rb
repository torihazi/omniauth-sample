class CreateUser < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.string :provider, null: false
      t.string :uid, null: false
      t.string :name, null: false
      t.string :email, null: false
      t.string :refresh_token, null: false
      t.timestamps

    end
    
    add_index :users, [:provider, :uid], unique: true
  end
end
