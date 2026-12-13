class Borrowing < ApplicationRecord
  belongs_to :book, inverse_of: :borrowings
  belongs_to :member, inverse_of: :borrowings
  accepts_nested_attributes_for :member, reject_if: :all_blank

  before_validation :set_due_on, on: :create
  after_save :sync_book_availability

  validates :borrowed_on, presence: true
  validates :due_on, presence: true
  validate :due_date_after_borrowed_date
  validate :book_must_be_available, on: :create

  scope :overdue, -> { where("due_on < ? AND returned_on IS NULL", Date.current) }

  private

  def set_due_on
    self.due_on ||= borrowed_on + 14.days if borrowed_on.present?
  end

  def due_date_after_borrowed_date
    return if borrowed_on.blank? || due_on.blank? || due_on > borrowed_on
    errors.add(:due_on, "должна быть позже даты выдачи")
  end

  def book_must_be_available
    return if book.blank? || book.available?
    errors.add(:book, "уже выдана другому читателю")
  end

  def sync_book_availability
    return unless book
    active_other_borrowings = book.borrowings.where(returned_on: nil).where.not(id: id).exists?
    book.update_column(:available, returned_on.present? && !active_other_borrowings)
  end
end
