require "test_helper"

class BooksControllerTest < ActionDispatch::IntegrationTest
  test "catalog page is available" do
    get books_url
    assert_response :success
    assert_select "h1", "Каталог книг"
  end
end
