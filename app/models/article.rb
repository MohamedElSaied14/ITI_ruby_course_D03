class Article < ApplicationRecord
  belongs_to :user

  has_one_attached :image

  before_save :auto_archive

  private

  def auto_archive
    if reports_count.to_i >= 3
      self.archived = true
    end
  end
end