class Schedule < ApplicationRecord
  scope :active, -> { where(deleted_at: nil) }

  validates :title, presence: true, length: { maximum: 20 }
  validates :start_date, presence: true
  validates :finish_date, presence: true
  validates :memo, length: { maximum: 500 }

  validate :finish_date_after_start_date

  private

  def finish_date_after_start_date
    return if start_date.blank? || finish_date.blank?
    if finish_date < start_date
      errors.add(:finish_date, "は開始日以降にしてください")
    end
  end
end