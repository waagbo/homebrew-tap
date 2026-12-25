cask "macos-enhancements" do
  version "1.0.1"
  sha256 "fda22664f193dff9d109970097a6c79afba653cb2d4a1ceb5601cca1250e3072"

  url "https://github.com/waagbo/macos-enhancements/archive/refs/tags/v#{version}.tar.gz"
  name "macOS enhancements"
  desc "Linux-style US International AltGr layout, with right Command as Option"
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
