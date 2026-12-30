# 画像の決まり（JPEGかPNG、5MBまで）。画像を付けるモデルで使い回す
module ImageValidatable
  extend ActiveSupport::Concern

  IMAGE_TYPES = %w[image/jpeg image/png]
  MAX_IMAGE_SIZE = 5.megabytes

  class_methods do
    def validates_image(name)
      validate do
        image = public_send(name)
        if image.attached?
          errors.add(name, "は、JPEGかPNGを選んでください") unless IMAGE_TYPES.include?(image.blob.content_type)
          errors.add(name, "は、5MBまでにしてください") if image.blob.byte_size > MAX_IMAGE_SIZE
        end
      end
    end
  end
end
