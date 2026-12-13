require "test_helper"

class BookTest < ActiveSupport::TestCase
  test "ISBN must be unique" do
    duplicate = Book.new(title: "Another", isbn: books(:one).isbn,
      publication_year: 2021, author: authors(:one))
    assert_not duplicate.valid?
    assert_includes duplicate.errors.attribute_names, :isbn
  end

  test "publication year cannot be in the future" do
    book = Book.new(title: "Future", isbn: "978-1-11111-111-1",
      publication_year: Date.current.year + 1, author: authors(:one))
    assert_not book.valid?
    assert_includes book.errors.attribute_names, :publication_year
  end
end
