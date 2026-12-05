# 本の一覧を db/csv/books.csv から読み込む。
# 同じタイトルの本があれば上書きするので、何度実行してもよい。

require "csv"

Book.transaction do
  CSV.foreach(Rails.root.join("db/csv/books.csv"), headers: true) do |row|
    Book.find_or_initialize_by(title: row["title"]).update row.to_hash
  end
end
