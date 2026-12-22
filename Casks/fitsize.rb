cask "fitsize" do
  version "1.0.0"
  sha256 "b549ec3382aff52b2f7bf584abab4c4ba6ebbb250677670fa42f9de479cffcfb"

  url "https://github.com/stack1245/FitSize/releases/download/v#{version}/FitSize-macos-universal.dmg"
  name "FitSize"
  desc "Compress and convert local files to a target size"
  homepage "https://github.com/stack1245/FitSize"

  # FitSize requires macOS 11 or later, below the Homebrew support floor.
  depends_on :macos

  app "FitSize.app"

  zap trash: [
    "~/Library/Application Support/com.fitsize.desktop",
    "~/Library/Caches/com.fitsize.desktop",
    "~/Library/Preferences/com.fitsize.desktop.plist",
    "~/Library/Saved Application State/com.fitsize.desktop.savedState",
    "~/Library/WebKit/com.fitsize.desktop",
  ]
end
