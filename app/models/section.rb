class Section < ApplicationRecord
  belongs_to :course
  has_and_belongs_to_many :students
  
  validates :name, presence: true
  validates :course_id, presence: true
end