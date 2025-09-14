class Experience < ApplicationRecord
  belongs_to :user
  
  validates :company, presence: true, length: { minimum: 2, maximum: 100 }
  validates :position, presence: true, length: { minimum: 2, maximum: 100 }
  validates :start_date, presence: true
  validates :description, presence: true, length: { minimum: 10, maximum: 1000 }
  validates :current, inclusion: { in: [true, false] }
  
  validate :end_date_after_start_date
  validate :end_date_required_if_not_current
  
  scope :current_jobs, -> { where(current: true) }
  scope :past_jobs, -> { where(current: false) }
  scope :by_date, -> { order(start_date: :desc) }
  
  private
  
  def end_date_after_start_date
    return unless start_date && end_date
    
    errors.add(:end_date, "deve ser posterior à data de início") if end_date < start_date
  end
  
  def end_date_required_if_not_current
    return if current?
    
    errors.add(:end_date, "é obrigatória para experiências passadas") if end_date.blank?
  end
end
