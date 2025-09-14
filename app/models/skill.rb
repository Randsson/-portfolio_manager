class Skill < ApplicationRecord
  belongs_to :user
  
  validates :name, presence: true, length: { minimum: 2, maximum: 50 }
  validates :level, presence: true, inclusion: { in: 1..5 }
  
  scope :by_level, -> { order(level: :desc) }
  
  def level_text
    case level
    when 1 then "Iniciante"
    when 2 then "Básico"
    when 3 then "Intermediário"
    when 4 then "Avançado"
    when 5 then "Expert"
    end
  end
end
