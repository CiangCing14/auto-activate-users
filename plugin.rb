# name: discourse-auto-activate
# about: Automatically activates and confirms users on signup
# version: 1.0
# authors: YourName

after_initialize do

  # 当用户创建完成后触发
  DiscourseEvent.on(:user_created) do |user|

    # 跳过邮箱确认
    if user.email_tokens.present?
      user.email_tokens.update_all(confirmed: true)
    end

    # 设置邮箱已确认
    user.email_confirmed = true

    # 激活账户
    user.active = true
    user.approved = true

    user.save!

  end

end
