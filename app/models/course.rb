class Course < ApplicationRecord
  belongs_to :prefix
  has_many :sections, dependent: :destroy
  has_rich_text :syllabus
  
  validates :number, presence: true, length: { minimum: 3, maximum: 4 }
  validates :number, uniqueness: { scope: :prefix_id }
end
