cask "chajda" do
  version "0.3.1"
  sha256 "bf209a8a4cac79ba1a728e000abf8c94a658b093ec766f792e11614d0d412004"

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
