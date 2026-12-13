class CreateBorrowings < ActiveRecord::Migration[7.1]
  def change
    create_table :borrowings do |t|
      t.references :book, null: false, foreign_key: true
      t.references :member, null: false, foreign_key: true
      t.date :borrowed_on, null: false
      t.date :due_on, null: false
      t.date :returned_on
      t.timestamps
    end
    add_index :borrowings, [:book_id, :returned_on]
  end
end
