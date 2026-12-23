cask "macrar" do
  version "0.4.0"
  sha256 "b1cb371f973334d412608363131b3c0c2bb665d2ee9d8d21b37c9a7c1b8f5f19"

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
