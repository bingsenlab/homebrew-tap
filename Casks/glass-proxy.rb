cask "glass-proxy" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "a11b87a3c53bee78bbdaa8cd487c6f17045f5aed5b005f3705409d1014aa39c9",
         intel: "202dacc92bcaa32e81d773ebc69a6147111dcaa045909a96cb1c39fc9da27d8f"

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
