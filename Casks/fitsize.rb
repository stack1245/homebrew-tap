cask "fitsize" do
  version "0.1.0"
  sha256 "c74576c594938a4380d588afe9be8b84669552eb2704bac45e682de4f0cad86a"

  url "https://github.com/stack1245/FitSize/releases/download/v#{version}/FitSize_#{version}_universal.dmg"
  name "FitSize"
  desc "Compress and convert local files to a target size"
  homepage "https://github.com/stack1245/FitSize"

  # Match the minimum deployment target of the distributed app.
  depends_on macos: ">= :big_sur" # rubocop:disable Homebrew/OSDependsOn

  app "FitSize.app"

  zap trash: [
    "~/Library/Application Support/com.fitsize.desktop",
    "~/Library/Caches/com.fitsize.desktop",
    "~/Library/Preferences/com.fitsize.desktop.plist",
    "~/Library/Saved Application State/com.fitsize.desktop.savedState",
    "~/Library/WebKit/com.fitsize.desktop",
  ]
end
