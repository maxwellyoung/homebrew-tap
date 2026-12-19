cask "margin" do
  version "1.2-59"
  sha256 "04a0810efa0dc55b96bb7220a84ee479ec59b5dd2cb19e419a46258ca9e14aa7"

  url "https://github.com/maxwellyoung/margin-releases/releases/download/v#{version}/Margin.dmg",
      verified: "github.com/maxwellyoung/margin-releases/"
  name "Margin"
  desc "Local-first call recorder, offline Whisper transcriber, and MCP context library"
  homepage "https://margin.maxwellyoung.info/"

  livecheck do
    url "https://github.com/maxwellyoung/margin-releases/releases/latest/download/appcast.xml"
    strategy :sparkle do |item|
      "#{item.short_version}-#{item.version}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Margin.app"
  binary "#{appdir}/Margin.app/Contents/Resources/bin/margin"

  zap trash: [
    "~/Library/Application Support/Margin",
    "~/Library/Caches/com.maxwellyoung.callrec",
    "~/Library/Preferences/com.maxwellyoung.callrec.plist",
    "~/.config/margin",
  ]
end
