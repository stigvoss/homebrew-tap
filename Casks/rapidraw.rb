cask "rapidraw" do
  arch arm: "15_aarch64", intel: "15-intel_x64"

  version "1.7.2"
  sha256 arm:   "80b0c4a026e3193c48a6a78cd8a43b72a2e94c5e1da068f798b15f925344cc02",
         intel: "9a633a0d7db6afdadea531cd1918ab03ee68c75185cf9a9b4cf247f5de9e3e60"

  url "https://github.com/CyberTimon/RapidRAW/releases/download/v#{version}/02_RapidRAW_v#{version}_macos-#{arch}.dmg"
  name "RapidRAW"
  desc "GPU-accelerated RAW image editor"
  homepage "https://github.com/CyberTimon/RapidRAW"

  livecheck do
    url :url
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "RapidRAW.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-d", "com.apple.quarantine", "{{appdir}}/RapidRAW.app"],
        sudo: false
  end

  zap trash: [
    "~/Library/Application Support/io.github.CyberTimon.RapidRAW",
    "~/Library/Caches/io.github.CyberTimon.RapidRAW",
    "~/Library/Preferences/io.github.CyberTimon.RapidRAW.plist",
    "~/Library/WebKit/io.github.CyberTimon.RapidRAW",
  ]
end
