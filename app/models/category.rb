# == Schema Information
#
# Table name: categories
#
#  id          :integer          not null, primary key
#  name        :string
#  description :text
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#

class Category < ApplicationRecord
    has_many :tasks

    validates :name, :description, presence: true
    validates :name, uniqueness: {case_sensitive: false}
    validate :due_date_validity
    def due_date_validity
        return  if due_date.blank?
        return if due_date >= Date.today
    end
    
end
