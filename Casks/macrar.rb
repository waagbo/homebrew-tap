cask "macrar" do
  version "0.3.1"
  sha256 "9b16c78342d68e22c4645475e4ebaf720b27a51965b141999ae41da335f7677d"

  url "https://github.com/waagbo/macrar/releases/download/v#{version}/MacRAR-#{version}.dmg"
  name "MacRAR"
  desc "Archive manager for RAR, ZIP, 7z and other formats"
  homepage "https://github.com/waagbo/macrar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MacRAR.app"

  uninstall quit: "com.waagbo.macrar"

  zap trash: [
    "~/Library/Application Scripts/com.waagbo.macrar.FinderMenu",
    "~/Library/Application Support/MacRAR",
    "~/Library/Caches/com.waagbo.macrar",
    "~/Library/Containers/com.waagbo.macrar.FinderMenu",
    "~/Library/HTTPStorages/com.waagbo.macrar",
    "~/Library/Preferences/com.waagbo.macrar.plist",
    "~/Library/Saved Application State/com.waagbo.macrar.savedState",
  ]
end
