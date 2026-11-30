cask "gauge-box" do
  version "1.1.0"
  sha256 "b0c360b499fe53a0795472accda79700faa481bab00c624b507362c033954ad4"

  url "https://github.com/EVAtiter/GaugeBox-release/releases/download/v#{version}/GaugeBoxStation-#{version}.zip"
  name "Gauge Box Station"
  desc "System gauges and remote buttons on an iPhone or iPad"
  homepage "https://github.com/EVAtiter/GaugeBox-release"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Gauge Box Station.app"

  uninstall launchctl: "com.slack-kingdom.gaugebox.agent",
            quit:      [
              "com.slack-kingdom.gaugebox",
              "com.slack-kingdom.gaugebox.agent",
            ]

  # 設定アプリの「アンインストール」と同じものを消す（設定・画像・雛形・UserDefaults・ペアリングの鍵・許可の記録）
  zap script: {
        executable: "/bin/sh",
        args:       [
          "-c",
          "s=com.slack-kingdom.gaugebox.paired-devices; " \
          "while /usr/bin/security delete-generic-password -s \"$s\" >/dev/null 2>&1; do :; done; " \
          "/usr/bin/tccutil reset All com.slack-kingdom.gaugebox.agent >/dev/null 2>&1; " \
          "/usr/bin/tccutil reset All com.slack-kingdom.gaugebox >/dev/null 2>&1; true",
        ],
      },
      trash:  [
        "~/Library/Application Support/GaugeBox",
        "~/Library/Preferences/com.slack-kingdom.gaugebox.agent.plist",
        "~/Library/Preferences/com.slack-kingdom.gaugebox.plist",
        "~/Library/Saved Application State/com.slack-kingdom.gaugebox.savedState",
      ]
end
