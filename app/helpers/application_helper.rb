module ApplicationHelper
  # 入力欄の下に、その欄のエラーを出す
  def field_error(record, name)
    message = record.errors.full_messages_for(name).first
    tag.p(message, class: "field-error") if message
  end
end
