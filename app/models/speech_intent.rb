class SpeechIntent < ApplicationRecord
  belongs_to :intentable, polymorphic: true

  enum intent_type: { raise: 'raise', inspire: 'inspire' }

  validates :name, presence: true, inclusion: { in: ->(intent) { intent.allowed_names } }

  def allowed_names
    case intent_type
    when 'raise'
      ["Raise Intentionality", "Raise Civility", "Raise Energy", "Raise Excellence"]
    when 'inspire'
      ["Inspire", "Equip", "Connect"]
    else
      []
    end
  end
end
