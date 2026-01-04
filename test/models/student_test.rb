require "test_helper"

class StudentTest < ActiveSupport::TestCase
  test "should not save student without name" do
    student = Student.new
    assert_not student.save
  end

  test "should save valid student" do
    student = Student.new(name: "John Doe")
    assert student.save
  end

  test "should auto-generate student_id" do
    student = Student.create!(name: "John Doe")
    assert_match /\A900\d{6}\z/, student.student_id
  end

  test "should generate sequential student_ids" do
    student1 = Student.create!(name: "John Doe")
    student2 = Student.create!(name: "Jane Doe")
    
    id1 = student1.student_id.to_i
    id2 = student2.student_id.to_i
    
    assert_equal id1 + 1, id2
  end

  test "should not save duplicate student_id" do
    student1 = Student.create!(name: "John Doe")
    student2 = Student.new(name: "Jane Doe", student_id: student1.student_id)
    assert_not student2.save
  end

  test "should not save student with invalid student_id format" do
    student = Student.new(name: "John Doe", student_id: "123456789")
    assert_not student.save
  end

  test "should not save student with name too short" do
    student = Student.new(name: "J")
    assert_not student.save
  end

  test "should not save student with name too long" do
    student = Student.new(name: "A" * 101)
    assert_not student.save
  end
end
