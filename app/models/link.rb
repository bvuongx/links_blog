class Link < ActiveRecord::Base
  validates :Title, presence: true
  validates :URL, presence: true
end
