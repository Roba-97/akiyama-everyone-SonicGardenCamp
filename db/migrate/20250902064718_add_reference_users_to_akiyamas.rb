class AddReferenceUsersToAkiyamas < ActiveRecord::Migration[8.0]
  def change
    add_reference(:akiyamas, :user, foreign_key: true, null: false)
  end
end
