class Blog < ApplicationRecord
  belongs_to :user
  has_one_attached :image
  has_many :likes, dependent: :destroy

  validates :title, presence: true
  validates :description, presence: true
  validate :correct_image_type   # ✅ run custom validation

  # Check if a blog is liked by a specific user
  def liked_by?(user)
    likes.exists?(user: user)
  end

  private

  def correct_image_type
    return unless image.attached?

    unless image.content_type.in?(%w[image/png image/jpg image/jpeg image/gif])
      errors.add(:image, "must be a PNG, JPG, JPEG, or GIF file")
      image.purge # remove invalid file immediately
    end
  end
end


