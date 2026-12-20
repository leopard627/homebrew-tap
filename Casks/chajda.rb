cask "chajda" do
  version "0.2.0"
  sha256 "e57fe641adadd4e2a4d8bad414f6782fd733ce1a24ff82a2e218cb1160ff909a"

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
