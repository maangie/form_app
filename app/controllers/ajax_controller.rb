# 選択ボックスで出版社を選び、非同期に本を検索する例を示すコントローラ。
# 元は form_tag の remote: true と .js.erb で書いていたものを Turbo Stream で書き直している。
class AjaxController < ApplicationController
  # GET / または GET /ajax/search
  # 選択ボックスに表示する出版社名を取得する。
  #
  # 戻り値:: なし
  def search
    @books = Book.select(:publish).distinct
  end

  # POST /ajax/result
  # 選択ボックスで指定された出版社で本を検索し、Turbo Stream で #result を書き換える。
  # Turbo Stream でないリクエストは検索画面に戻す。
  #
  # 戻り値:: なし
  def result
    @books = Book.where(publish: params[:publish])

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to ajax_search_path }
    end
  end
end
