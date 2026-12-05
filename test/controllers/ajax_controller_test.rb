require "test_helper"

# AjaxController のテスト。
class AjaxControllerTest < ActionDispatch::IntegrationTest
  # 出版社の選択ボックスが重複なく表示され、SBクリエイティブが選ばれていることを確かめる。
  #
  # 戻り値:: なし
  test "出版社の選択ボックスを表示する" do
    get root_url

    assert_response :success
    assert_select "form[action=?][method=post]", ajax_result_path
    assert_select "select[name=publish] option", 2
    assert_select "select[name=publish] option[selected]", "SBクリエイティブ"
    assert_select "ul#result"
  end

  # 検索の応答が、その出版社の本だけで #result を書き換える Turbo Stream であることを確かめる。
  #
  # 戻り値:: なし
  test "出版社で検索すると Turbo Stream で #result を書き換える" do
    post ajax_result_url, params: { publish: "技術評論社" }, as: :turbo_stream

    assert_response :success
    assert_equal "text/vnd.turbo-stream.html", response.media_type
    assert_select "turbo-stream[action=update][target=result] template" do |template|
      fragment = Nokogiri::HTML5.fragment(template.inner_html)
      titles = fragment.css("li a").map(&:text).sort
      assert_equal [ "Ruby on Rails 4アプリケーションプログラミング", "パーフェクトRuby" ], titles
      assert_includes fragment.css("li a").map { |a| a["href"] },
                      "http://www.books.or.jp/ResultDetail.aspx?isbn=9784774158792"
    end
  end

  # Turbo Stream でないリクエストは検索画面に戻すことを確かめる。
  #
  # 戻り値:: なし
  test "HTML で検索すると検索画面に戻す" do
    post ajax_result_url, params: { publish: "技術評論社" }

    assert_redirected_to ajax_search_url
  end
end
