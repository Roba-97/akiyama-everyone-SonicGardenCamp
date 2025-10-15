class CreateAkiyamas < ActiveRecord::Migration[8.0]
  def change
    create_table :akiyamas do |t|
      t.string :name, null: false
      t.string :job, null: false
      t.integer :age, null: false
      t.string :gender, null: false

      t.timestamps
    end
  end
end
