module LocksHelper
  def time_based_lock? day
    ( day < Date.current ) && !current_user.can_edit_history
  end
end
