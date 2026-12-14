cask "glass-proxy" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "f4e69d603c7fce9496936cc877e426e3d35cea7fc615d6817434716ad8bcee62",
         intel: "98cde8412cabbac2752530da5700cc7cfee29b8f80ec2d5bba932d4762794fde"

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
