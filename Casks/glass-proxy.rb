cask "glass-proxy" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.1"
  sha256 arm:   "78352a52500f73937c317d828a45c454fcf31db7bf4de77ff4b33f7244dc2c39",
         intel: "7a5c4ec12877a6222f5053272708dc86abf76bbaf3c137a8c99dc513563a79c9"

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
