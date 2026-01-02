class Post < ApplicationRecord
  validates :title, :body, presence: true, on: :publish

  def publish
    save if valid?(:publish)
  end
end
