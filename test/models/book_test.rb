require "test_helper"

# Book と、本の一覧を読み込む seeds のテスト。
class BookTest < ActiveSupport::TestCase
  # seeds で CSV の本がすべて登録され、もう一度実行しても増えないことを確かめる。
  #
  # 戻り値:: なし
  test "seeds で CSV の本を読み込み、二度実行しても重複しない" do
    Book.delete_all
    csv_rows = CSV.read(Rails.root.join("db/csv/books.csv"), headers: true).size

    2.times { load Rails.root.join("db/seeds.rb") }

    assert_equal csv_rows, Book.count
    assert_equal "9784797372274", Book.find_by!(title: "たのしいRuby第4版").isbn
  end
end
