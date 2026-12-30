module ApplicationHelper
  # 入力欄の下に、その欄のエラーを出す
  def field_error(record, name)
    message = record.errors.full_messages_for(name).first
    tag.p(message, class: "field-error") if message
  end

  # 画像を出す（ないときは、ペンギンの絵を出す）
  def image_or_penguin(image)
    if image.attached? && image.blob.persisted?
      image_tag image, alt: "", class: "photo-image"
    else
      image_tag "penguin.svg", alt: "", class: "photo-penguin"
    end
  end
end
