require "test_helper"

class PrefixTest < ActiveSupport::TestCase
  test "should not save prefix without name" do
    prefix = Prefix.new
    assert_not prefix.save
  end

  test "should save valid prefix" do
    prefix = Prefix.new(name: "ENG")
    assert prefix.save
  end

  test "should not save duplicate prefix name" do
    Prefix.create!(name: "PHYS")
    prefix = Prefix.new(name: "PHYS")
    assert_not prefix.save
  end

  test "should not save prefix with name too short" do
    prefix = Prefix.new(name: "C")
    assert_not prefix.save
  end

  test "should not save prefix with name too long" do
    prefix = Prefix.new(name: "A" * 11)
    assert_not prefix.save
  end
end
