class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable,
         :rememberable, :validatable

  has_one :member, dependent: :nullify, inverse_of: :user
  before_validation :set_default_role
  after_create :create_reader_profile

  validates :role, inclusion: { in: %w[librarian reader] }

  def librarian?
    role == "librarian"
  end

  private

  def set_default_role
    self.role = "reader" if role.blank?
  end

  def create_reader_profile
    return unless reader? && member.nil?
    existing_member = Member.find_by(email: email)
    if existing_member
      existing_member.update!(user: self) if existing_member.user.nil?
    else
      create_member!(name: email.split("@").first, email: email)
    end
  end

  def reader?
    role == "reader"
  end
end
