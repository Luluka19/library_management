class Member < ApplicationRecord
  belongs_to :user, optional: true, inverse_of: :member
  has_many :borrowings, dependent: :restrict_with_error, inverse_of: :member
  has_one_attached :id_scan

  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }
end
