# frozen_string_literal: true

# name: auto-activate-users
# about: Automatically activates new users (for internal/testing use only)
# version: 0.1
# authors: Your Name

enabled_site_setting :auto_activate_enabled

after_initialize do
  DiscourseEvent.on(:user_created) do |user|
    next unless SiteSetting.auto_activate_enabled

    user.activate
    user.email_tokens.update_all(confirmed: true)

    Rails.logger.info("Auto-activated user: #{user.username}")
  end
end
