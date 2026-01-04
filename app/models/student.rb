class Student < ApplicationRecord
  has_and_belongs_to_many :sections, dependent: :destroy
  
  before_validation :generate_student_id, on: :create
  
  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :student_id, presence: true, uniqueness: true, format: { with: /\A900\d{6}\z/ }
  
  private
  
  def generate_student_id
    return if student_id.present?
    
    last_student = Student.order(:student_id).last
    if last_student && last_student.student_id.match?(/\A900\d{6}\z/)
      last_number = last_student.student_id[3..8].to_i
      new_number = last_number + 1
    else
      new_number = 0
    end
    
    self.student_id = format("900%06d", new_number)
  end
end
