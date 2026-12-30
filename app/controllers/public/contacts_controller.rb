class Public::ContactsController < ApplicationController
  # お問い合わせの画面（だれでも使える）
  def new
    @contact = Contact.new
  end

  # 管理者にメールを送る
  def create
    @contact = Contact.new(contact_params)
    if @contact.valid?
      ContactMailer.received(@contact).deliver_now
      redirect_to about_path, notice: "送信しました", status: :see_other
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def contact_params
    params.require(:contact).permit(:name, :email, :body)
  end
end
