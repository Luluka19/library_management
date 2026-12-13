require "test_helper"
require "devise/test/integration_helpers"

class BorrowingsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "librarian can create a borrowing and is redirected" do
    librarian = User.create!(email: "librarian-test@example.test", password: "Password123!", role: "librarian")
    member = Member.create!(name: "New Test Reader", email: "new-reader@example.test")
    book = Book.create!(title: "New Controller Test Book", isbn: "978-1-33333-333-3",
      publication_year: 2021, author: authors(:one))
    sign_in librarian

    assert_difference("Borrowing.count", 1) do
      post borrowings_url, params: { borrowing: { book_id: book.id, member_id: member.id,
        borrowed_on: Date.current } }
    end
    assert_response :redirect
    assert_not book.reload.available?
  end
end
