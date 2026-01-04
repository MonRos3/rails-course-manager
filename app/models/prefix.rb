class Prefix < ApplicationRecord
  has_many :courses, dependent: :destroy
  has_rich_text :content
  
  validates :name, presence: true, uniqueness: true, length: { minimum: 2, maximum: 10 }
end
