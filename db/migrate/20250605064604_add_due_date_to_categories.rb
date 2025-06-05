class AddDueDateToCategories < ActiveRecord::Migration[8.0]
  def change
    add_column :categories, :due_date, :date
  end
end
