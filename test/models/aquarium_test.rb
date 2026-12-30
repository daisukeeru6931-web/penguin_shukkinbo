require "test_helper"

class AquariumTest < ActiveSupport::TestCase
  setup { @aquarium = aquariums(:kagawa) }

  test "都道府県は、住所から自動で決まる" do
    @aquarium.update!(address: "京都府宮津市文珠")
    assert_equal "京都府", @aquarium.prefecture
  end

  test "住所は、都道府県から入れる" do
    @aquarium.address = "宮津市文珠"
    assert_not @aquarium.valid?
  end

  test "種類は、1種以上必ず選ぶ" do
    aquarium = Aquarium.new(name: "見本", address: "京都府宮津市文珠", latitude: 35.5, longitude: 135.1)
    assert_not aquarium.valid?
    aquarium.species = [species(:emperor)]
    assert aquarium.valid?
  end

  test "記録がある水族館は、削除できない" do
    assert_not aquariums(:aichi).destroy
    assert @aquarium.destroy
  end
end
