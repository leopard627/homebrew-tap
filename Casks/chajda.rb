cask "chajda" do
  version "0.3.0"
  sha256 "014d9dc9a4392cea7d8c19227aa4b5bc57813c9cbed07bdafac3e6eda4dd7325"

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
