cask "cmdpath" do
  version "1.2.0"
  sha256 "7c97062a293c35c344fe36f4fe3e50b3af477ea2d4a67aac3f8d66eaf308c64f"

  url "https://github.com/EVAtiter/CmdPath-release/releases/download/v#{version}/CmdPath-#{version}.zip"
  name "CmdPath"
  desc "Restores the Cmd-click folder path menu on Finder window titles"
  homepage "https://github.com/EVAtiter/CmdPath-release"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CmdPath.app"

  zap trash: "~/Library/Preferences/com.slack-kingdom.cmdpath.plist"
end
