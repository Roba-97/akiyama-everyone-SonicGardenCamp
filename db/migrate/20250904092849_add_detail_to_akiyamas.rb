class AddDetailToAkiyamas < ActiveRecord::Migration[8.0]
  def change
    add_column :akiyamas, :detail, :text, null: false, default: ""
  end
end
