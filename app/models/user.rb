class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :akiyamas, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :liked_posts, through: :likes, source: :post

  def like(post)
    liked_posts << post
  end

  def unlike(post)
    likes.find_by(post_id: post.id).destroy
  end

  def post_liked?(post)
    liked_posts.exists?(id: post.id)
  end

  def toggle_like(post)
    if post_liked?(post)
      unlike(post)
    else
      like(post)
    end
  end
end
