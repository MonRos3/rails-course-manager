# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Clear existing data
Student.destroy_all
Section.destroy_all
Course.destroy_all
Prefix.destroy_all

# Create prefixes
prefixes = [
  Prefix.create!(name: "CS"),
  Prefix.create!(name: "MATH"),
  Prefix.create!(name: "ENG"),
  Prefix.create!(name: "PHYS")
]

# Create courses
courses = []
prefixes.each do |prefix|
  3.times do |i|
    course = Course.create!(
      prefix: prefix,
      number: "#{(i + 1) * 100 + rand(1..99)}",
      syllabus: "<h2>Course Overview</h2><p>#{Faker::Lorem.paragraph(sentence_count: 3)}</p><h3>Learning Objectives</h3><ul><li>#{Faker::Lorem.sentence}</li><li>#{Faker::Lorem.sentence}</li></ul>"
    )
    courses << course
  end
end

# Create sections
sections = []
courses.each do |course|
  2.times do |i|
    section = Section.create!(
      course: course,
      name: "Section #{(i + 1).to_s.rjust(2, '0')}"
    )
    sections << section
  end
end

# Create students
students = []
20.times do
  student = Student.create!(
    name: Faker::Name.name
  )
  students << student
end

# Assign students to sections
students.each do |student|
  student.sections << sections.sample(rand(1..4))
end

puts "Created #{Prefix.count} prefixes"
puts "Created #{Course.count} courses"
puts "Created #{Section.count} sections"
puts "Created #{Student.count} students"
