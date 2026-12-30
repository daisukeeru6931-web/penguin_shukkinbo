require "test_helper"

class SpeciesTest < ActiveSupport::TestCase
  test "同じ名前の種類は、登録できない" do
    assert_not Species.new(name: "コウテイペンギン").valid?
  end

  test "水族館で使っている種類は、削除できない" do
    assert_not species(:humboldt).destroy
  end
end
