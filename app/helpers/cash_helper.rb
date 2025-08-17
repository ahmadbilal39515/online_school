module CashHelper
  def cash_currency_name singular: false
    name = (current_studio && current_studio.custom_name_for_eagle_bucks.presence) || (current_studio && "#{ current_studio.attendee_singular.humanize } Bucks") || "Eagle Bucks"
    name = name.singularize if singular
    return name
  end

  def cash_transaction_ocassion_to_action occasion
    return "asked" if occasion == "ask"
    return "gave" if occasion == "give"
    return "reset" if occasion == "reset"
  end

  def last_cash_reset_date
    @_last_cash_reset_date ||= ( CashReset.where(studio: current_studio).last.try(:created_at) || current_studio.created_at )
  end

  def balance_pill_class balance
    balance > 0 ? "blue" : "red"
  end

  def red_class_if_negative integer
    "red" if integer < 0
  end

  def prettify_amount amount
    number_to_currency(amount).gsub(/\.00$/, "")
  end
end
