cask "chajda" do
  version "0.2.1"
  sha256 "95b9a357f8df156e262b2c716dfd7b93ed3a58a608b4f58ed48ce9cadb405fee"

  url "https://github.com/leopard627/Chajda/releases/download/v#{version}/Chajda-#{version}-macOS-universal.zip"
  name "Chajda"
  name "찾다"
  desc "Local filename search with Korean initials and Quick Look"
  homepage "https://github.com/leopard627/Chajda"

  depends_on macos: :sonoma

  app "Chajda.app"

  zap trash: [
    "~/Library/Application Support/io.alpsoft.chajda",
    "~/Library/Caches/io.alpsoft.chajda",
    "~/Library/Preferences/io.alpsoft.chajda.plist",
    "~/Library/Saved Application State/io.alpsoft.chajda.savedState",
  ]
end
