cask "sendblocker" do
  version "1.1.0"
  sha256 "aa00991f45468e3cf2f5d23c08ac3dfefb7e4aa6cf10b36cf6457dd9105c801e"

  url "https://github.com/EVAtiter/SendBlocker-release/releases/download/v#{version}/SendBlocker-#{version}.zip"
  name "SendBlocker"
  desc "Swaps Return and Shift+Return keys in selected apps"
  homepage "https://github.com/EVAtiter/SendBlocker-release"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "SendBlocker.app"

  zap trash: "~/Library/Application Support/SendBlocker"
end
