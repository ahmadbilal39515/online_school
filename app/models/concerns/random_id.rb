module RandomId
  extend ActiveSupport::Concern

  included do
    before_create :randomize_id

    validates :random_id, uniqueness: true
  end

  def to_param
    random_id
  end

  def randomize_id
    begin
      self.random_id = random_id_pattern
    end while self.class.where(random_id: self.random_id).exists?
  end

  private

    def random_id_pattern
      SecureRandom.hex(4)
    end
end
