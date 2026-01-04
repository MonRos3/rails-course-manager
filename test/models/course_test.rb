require "test_helper"

class CourseTest < ActiveSupport::TestCase
  def setup
    @prefix = Prefix.create!(name: "TEST#{rand(1000)}")
  end

  test "should not save course without number" do
    course = Course.new(prefix: @prefix)
    assert_not course.save
  end

  test "should not save course without prefix" do
    course = Course.new(number: "101")
    assert_not course.save
  end

  test "should save valid course" do
    course = Course.new(prefix: @prefix, number: "101")
    assert course.save
  end

  test "should not save duplicate course number for same prefix" do
    Course.create!(prefix: @prefix, number: "101")
    course = Course.new(prefix: @prefix, number: "101")
    assert_not course.save
  end

  test "should save same course number for different prefix" do
    Course.create!(prefix: @prefix, number: "101")
    other_prefix = Prefix.create!(name: "OTHER#{rand(1000)}")
    course = Course.new(prefix: other_prefix, number: "101")
    assert course.save
  end

  test "should not save course with number too short" do
    course = Course.new(prefix: @prefix, number: "10")
    assert_not course.save
  end

  test "should not save course with number too long" do
    course = Course.new(prefix: @prefix, number: "10101")
    assert_not course.save
  end
end
