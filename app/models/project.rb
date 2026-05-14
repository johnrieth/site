class Project < ApplicationRecord
  has_rich_text :description

  validates :title, presence: true

  scope :ordered, -> { order(Arel.sql("position IS NULL, position ASC"), created_at: :desc) }
end
