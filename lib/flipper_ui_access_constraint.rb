class FlipperUIAccessConstraint
    def initialize(allowed_emails)
      @allowed_emails = allowed_emails
    end

    def matches?(_request)
      user = Current.user || fallback_user
  
      Rails.logger.info "[FlipperUI] attempting access for: #{user&.email || 'none'}"
  
      user&.super_admin? && @allowed_emails.include?(user.email)
    end

    private

    def fallback_user
      fallback_emails.each do |email|
        user = User.find_by(email: email)
        return user if user
      end
    end

    def fallback_emails
      ENV.fetch("FLIPPER_FALLBACK_EMAILS", "").to_s.split(",").map(&:strip)
    end
  end
