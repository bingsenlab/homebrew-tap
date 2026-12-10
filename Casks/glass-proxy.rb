cask "glass-proxy" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "50abe45dd6ae53734e90110a912930a612a48a024c820e47ddf19915c0028e72",
         intel: "be0cba6e20c1150208c2a98fc674b2a9bb7fb0cdcfcc00e5eaa6825e24ad7a68"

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
