class Project < ApplicationRecord
  belongs_to :user
  
  validates :title, presence: true, length: { minimum: 3, maximum: 100 }
  validates :description, presence: true, length: { minimum: 10, maximum: 1000 }
  validates :technologies, presence: true
  validates :github_url, format: { with: URI::regexp(%w[http https]), allow_blank: true }
  validates :live_url, format: { with: URI::regexp(%w[http https]), allow_blank: true }
  
  scope :recent, -> { order(created_at: :desc) }
end
