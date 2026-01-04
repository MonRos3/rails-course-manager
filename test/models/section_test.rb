require "test_helper"

class SectionTest < ActiveSupport::TestCase
  def setup
    @prefix = Prefix.create!(name: "TEST#{rand(1000)}")
    @course = Course.create!(prefix: @prefix, number: "101")
  end

  test "should not save section without name" do
    section = Section.new(course: @course)
    assert_not section.save
  end

  test "should not save section without course" do
    section = Section.new(name: "Section 01")
    assert_not section.save
  end

  test "should save valid section" do
    section = Section.new(course: @course, name: "Section 01")
    assert section.save
  end

  test "should not delete course when section is deleted" do
    section = Section.create!(course: @course, name: "Section 01")
    section.destroy
    assert Course.exists?(@course.id)
  end
end
