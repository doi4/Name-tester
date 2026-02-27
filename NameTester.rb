# NameTester.rb tests class Name and its operations
#
# Begun by: Dr. Adams, for CS 214 at Calvin College.
# Completed by:
# Date:
####################################################

require 'test/unit/assertions'   # needed for assert
include Test::Unit::Assertions

class Name

  attr_reader :first, :middle, :last

  def initialize(first, middle, last)
    @first, @middle, @last = first, middle, last
  end

  def fullName
    "#{@first} #{@middle} #{@last}"
  end

  def print
    puts fullName
    fullName
  end

  def set_first(new_first)
    @first = new_first
  end

  def set_middle(new_middle)
    @middle = new_middle
  end

  def set_last(new_last)
    @last = new_last
  end

  def lfmi
    "#{@last}, #{@first} #{@middle[0]}."
  end

  def read
    print "Enter first name: "
    @first = gets.chomp
    print "Enter middle name: "
    @middle = gets.chomp
    print "Enter last name: "
    @last = gets.chomp
  end

end


def testName
   name = Name.new("John", "Paul", "Jones")

   assert name.first == "John", "first failed"
   assert name.middle == "Paul", "middle failed"
   assert name.last == "Jones", "last failed"
   assert name.fullName == "John Paul Jones", "fullName failed"
   assert name.print == "John Paul Jones", "print failed"

   name.set_first("George")
   assert name.first == "George", "set_first failed"

   name.set_middle("Harold")
   assert name.middle == "Harold", "set_middle failed"

   name.set_last("Harrison")
   assert name.last == "Harrison", "set_last failed"

   name2 = Name.new("John", "Paul", "Jones")
   assert name2.lfmi == "Jones, John P.", "lfmi failed"

   print "All tests passed!\n"
end

testName