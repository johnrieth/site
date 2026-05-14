class Post < ApplicationRecord
  has_rich_text :body

  validates :title, presence: true
  validates :slug,  presence: true, uniqueness: true

  before_validation :set_slug, if: -> { slug.blank? && title.present? }

  scope :published, -> {
    where.not(published_at: nil)
      .where("published_at <= ?", Time.current)
      .order(published_at: :desc)
  }

  def to_param = slug

  def published?
    published_at.present? && published_at <= Time.current
  end

  private

  def set_slug
    self.slug = title.parameterize
  end
end
