class Akiyama < ApplicationRecord
  extend Enumerize
  enumerize :gender, in: [ :male, :female, :none ],i18n_scope: "gender"

  belongs_to :user
  has_one :post, dependent: :destroy
  has_one_attached :image

  validates :name, presence: true
  validates :job, presence: true
  validates :age, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :gender, presence: true
  validates :detail, presence: true, length: { maximum: 600 }
end
