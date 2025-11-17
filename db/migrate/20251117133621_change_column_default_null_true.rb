class ChangeColumnDefaultNullTrue < ActiveRecord::Migration[7.2]
  def change
    change_column_null :users, :refresh_token, true
  end
end
