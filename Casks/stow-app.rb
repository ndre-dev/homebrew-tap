cask "stow-app" do
  version "1.0.0"
  sha256 "339b99e62da992a3653e3599e324e5a763bce5f009beaa13634b088b2d972105"

  url "https://github.com/ndre-dev/Stow/releases/download/v#{version}/Stow.zip"
  name "Stow"
  desc "Sorts loose files into folders with Apple's on-device model"
  homepage "https://github.com/ndre-dev/Stow"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Stow.app"

  # The app is not notarised yet. Clear the quarantine flag so it opens
  # without a Gatekeeper prompt. Remove this once releases are notarised.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Stow.app"]
  end

  uninstall quit: "dev.ndre.stow"

  zap trash: [
    "~/Library/Application Support/Stow",
    "~/Library/Preferences/dev.ndre.stow.plist",
  ]
end
