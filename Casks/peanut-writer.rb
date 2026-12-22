cask "peanut-writer" do
  version "0.2.1"
  sha256 "b433e1afc0f0936fda81fbd2bce1c1038510d4fb42455fb32740df242aab8873"

  url "https://github.com/dustinmichels/peanut-writer/releases/download/v#{version}/Peanut-Writer.dmg"
  name "Peanut Writer"
  desc "Word processor that writes Markdown, with Typst preview and PDF and Word export"
  homepage "https://dustinmichels.github.io/peanut-writer/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Peanut Writer.app"
  binary "#{appdir}/Peanut Writer.app/Contents/MacOS/pw"

  uninstall quit: "com.dustinmichels.peanutwriter"

  zap trash: [
    "~/Library/Application Support/Peanut Writer",
    "~/Library/Application Support/Peanut Writer GPUI",
    "~/Library/Caches/Peanut Writer",
    "~/Library/Caches/Peanut Writer GPUI",
    "~/Library/Caches/com.dustinmichels.peanutwriter",
    "~/Library/WebKit/com.dustinmichels.peanutwriter",
  ]
end
