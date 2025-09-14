class User < ApplicationRecord
  has_secure_password
  
  has_many :projects, dependent: :destroy
  has_many :skills, dependent: :destroy
  has_many :experiences, dependent: :destroy
  
  # Active Storage para avatar
  has_one_attached :avatar
  
  validates :name, presence: true, length: { minimum: 2, maximum: 50 }
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :bio, length: { maximum: 500 }
  validates :password, presence: true, length: { minimum: 6 }, on: :create
  validates :password, length: { minimum: 6 }, allow_blank: true, on: :update
  
  # Validação do avatar
  validate :avatar_content_type
  validate :avatar_size

  private

  def avatar_content_type
    return unless avatar.attached?
    
    unless avatar.content_type.in?(%w[image/jpeg image/png image/gif image/webp])
      errors.add(:avatar, 'deve ser uma imagem válida (JPEG, PNG, GIF ou WebP)')
    end
  end

  def avatar_size
    return unless avatar.attached?
    
    if avatar.byte_size > 5.megabytes
      errors.add(:avatar, 'deve ter menos de 5MB')
    end
  end
end
