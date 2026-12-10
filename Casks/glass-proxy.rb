cask "glass-proxy" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.2"
  sha256 arm:   "345d1fee1f9d1b03f303da79d850861fb715d68f23d7bc9207b89d31b873a14c",
         intel: "51f86df999a5949336b76845256cb0da445c49c4992b00d9b6a7e112507bf9df"

  url "https://github.com/bingsenlab/glass-proxy/releases/download/v#{version}/GlassProxy_#{version}_#{arch}.dmg"
  name "GlassProxy"
  desc "Modern cross-platform network debugging proxy powered by mitmproxy"
  homepage "https://github.com/bingsenlab/glass-proxy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "GlassProxy.app"
  binary "#{appdir}/GlassProxy.app/Contents/MacOS/glassproxy"

  zap trash: [
    "~/Library/Application Support/com.bingsenlab.glassproxy",
    "~/Library/Caches/com.bingsenlab.glassproxy",
    "~/Library/Preferences/com.bingsenlab.glassproxy.plist",
    "~/Library/Saved Application State/com.bingsenlab.glassproxy.savedState",
    "~/Library/WebKit/com.bingsenlab.glassproxy",
  ]
end
