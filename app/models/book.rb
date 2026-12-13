class Book < ApplicationRecord
  belongs_to :author, inverse_of: :books
  has_many :borrowings, dependent: :restrict_with_error, inverse_of: :book
  has_one_attached :cover

  validates :title, presence: true
  validates :isbn, presence: true, uniqueness: true,
                   format: { with: /\A[0-9Xx-]+\z/, message: "может содержать только цифры, дефисы и X" }
  validates :publication_year, numericality: { only_integer: true,
    greater_than: 1000, less_than_or_equal_to: -> { Date.current.year } }

  scope :available, -> { where(available: true) }
  scope :search, ->(query) {
    return all if query.blank?
    left_joins(:author).where("books.title ILIKE :q OR books.isbn ILIKE :q OR authors.name ILIKE :q", q: "%#{Book.sanitize_sql_like(query)}%")
  }
end
