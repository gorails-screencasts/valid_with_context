class Post < ApplicationRecord
  validates :title, :body, presence: true, on: :publish

  def publish
    save(context: :publish)
  end
end
