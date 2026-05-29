class Transaction < ApplicationRecord
  belongs_to :budget

  enum :transaction_type, { expense: 0, income: 1 }

  validates :name, :amount, :due_date, :transaction_type, presence: true

  def formatted_due_date
    due_date&.strftime("%b %d, %Y") || "-"
  end

  def type_badge_class
    transaction_type == "income" ? "badge badge--income" : "badge badge--expense"
  end

  def self.types_for_select
    transaction_types.keys.map { [ it.capitalize, it ] }
  end
end
