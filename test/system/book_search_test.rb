require "application_system_test_case"

# ブラウザで出版社を選んで検索し、本の一覧が表示されることを確かめるテスト。
class BookSearchTest < ApplicationSystemTestCase
  # 検索すると、ページを移動せずにその出版社の本へのリンクが並ぶことを確かめる。
  #
  # 戻り値:: なし
  test "出版社を選んで検索すると本の一覧が表示される" do
    visit root_url

    select "技術評論社", from: "publish"
    click_on "検索"

    within "#result" do
      assert_link "パーフェクトRuby", href: "http://www.books.or.jp/ResultDetail.aspx?isbn=9784774158792"
      assert_link "Ruby on Rails 4アプリケーションプログラミング"
      assert_selector "li", count: 2
    end
    assert_current_path root_path
  end

  # 別の出版社で検索し直すと、一覧が入れ替わることを確かめる。
  #
  # 戻り値:: なし
  test "検索し直すと一覧が入れ替わる" do
    visit root_url

    select "技術評論社", from: "publish"
    click_on "検索"
    assert_selector "#result li", count: 2

    select "SBクリエイティブ", from: "publish"
    click_on "検索"

    within "#result" do
      assert_selector "li", count: 1
      assert_link "たのしいRuby第4版"
    end
  end
end
