cask "sendblocker" do
  version "1.2.0"
  sha256 "cbe4318716b559952494140366f251d0009a42af2bf3ee984f924c4303a944f4"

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
