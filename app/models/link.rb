require 'uri'

class Link < ActiveRecord::Base
  validates :Title, presence: true
  validates :URL, presence: true, format: { with: /\A#{URI::DEFAULT_PARSER.make_regexp(['http', 'https'])}\z/, message: 'must be a valid HTTP or HTTPS URL' }
  validates :Description, length: { maximum: 5000 }
end
