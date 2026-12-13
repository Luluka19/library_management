require "test_helper"

class BorrowingTest < ActiveSupport::TestCase
  test "due date defaults to fourteen days after borrowed date" do
    book = Book.create!(title: "New test book", isbn: "978-1-22222-222-2",
      publication_year: 2022, author: authors(:one))
    borrowing = Borrowing.create!(book: book, member: members(:one), borrowed_on: Date.current)
    assert_equal Date.current + 14.days, borrowing.due_on
    assert_not book.reload.available?
  end
end
