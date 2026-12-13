class Author < ApplicationRecord
  has_many :books, dependent: :restrict_with_error, inverse_of: :author
  accepts_nested_attributes_for :books, allow_destroy: true, reject_if: :all_blank

  validates :name, presence: true
end
