class ApplicationMailer < ActionMailer::Base
  default from: "Journey Tracker <no-reply+journey@actonacademy.org>"
  layout 'mailer'
  helper ApplicationHelper, AvatarsHelper

  before_action :set_headers

  def set_headers
    mailer = self.class.name
    headers "X-SMTPAPI" => {
      category: [ "JT##{mailer}##{action_name}" ]
    }.to_json
  end
end
