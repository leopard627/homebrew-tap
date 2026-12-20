cask "chajda" do
  version "0.3.2"
  sha256 "21d1989ea46bbe5d73853db076538fc89acde778eb405aebc5ab9b379917f2d4"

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
