class NotificationsMailer < ApplicationMailer
  def badge_review_change badge_assignment
    @badge_assignment = badge_assignment
    mail to: @badge_assignment.user_email,
         subject: "Badge Review set to #{ badge_assignment.status.humanize }: #{ badge_assignment.badge_name }"
  end

  def new_message message
    @message = message
    mail to: @message.recipient_email,
         subject: "Message from #{ @message.sender_name }: #{ @message.title }"
  end

  def new_notification notification
    @notification = notification
    mail to: @notification.recipient_email,
         subject: @notification.summary
  end

  def new_mentor_invite invite
    @invite = invite
    mail to: @invite.mentor_email,
         subject: "#{ @invite.user_name } has invited you to be their mentor"
  end

  def welcome_to_jt user
    @user = user
    mail to: @user.email,
         subject: "Welcome to Journey Tracker!"
  end
end
