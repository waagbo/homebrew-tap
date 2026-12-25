cask "macos-enhancements" do
  version "1.1.0"
  sha256 "7ce74dc82fe85198d95e5161c7f3586f0c38dfe4a89c1cfcc1ad5a017b953b47"

  url "https://github.com/waagbo/macos-enhancements/archive/refs/tags/v#{version}.tar.gz"
  name "macOS enhancements"
  desc "Linux-style US International AltGr layout, with right Command and Option swapped"
  homepage "https://github.com/waagbo/macos-enhancements"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  installer script: {
    executable: "macos-enhancements-#{version}/setup.sh",
    args:       ["install"],
  }

  uninstall script: {
    executable: "macos-enhancements-#{version}/setup.sh",
    args:       ["uninstall"],
  }

  # Uninstalling already removes everything this cask adds.
  zap :not_required

  caveats <<~EOS
    To turn on the layout, open System Settings > Keyboard > Text Input >
    Input Sources > Edit and add "US International AltGr Dead Keys".
    If it isn't listed, log out and back in.
  EOS
end
