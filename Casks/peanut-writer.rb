cask "peanut-writer" do
  version "0.2.2"
  sha256 "cbeba708f4d77e5c70e1a8d4f0f54cf3fe197c0c65d2c25d467faeb6e2022bb6"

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
  binary "#{appdir}/Peanut Writer.app/Contents/Resources/pw"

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
