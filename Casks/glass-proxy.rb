cask "glass-proxy" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "be62ead5f489571e7bf54a7a2385b9e41dedca001b510794eb4b29e007bd7471",
         intel: "9c5de801afeb3f1484e905beff15a614e935a1f7611dff3300c0e921c7388940"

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

  zap trash: [
    "~/Library/Application Support/com.bingsenlab.glassproxy",
    "~/Library/Caches/com.bingsenlab.glassproxy",
    "~/Library/Preferences/com.bingsenlab.glassproxy.plist",
    "~/Library/Saved Application State/com.bingsenlab.glassproxy.savedState",
    "~/Library/WebKit/com.bingsenlab.glassproxy",
  ]
end
