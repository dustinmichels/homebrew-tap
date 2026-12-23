cask "resume-builder" do
  version "0.1.3"
  sha256 "1f96ff524dc50597e678fae2cc9cdaf17f0fdea30db29cc0a7370e739c121760"

  url "https://github.com/dustinmichels/resume-builder/releases/download/v#{version}/Resume-Builder.dmg"
  name "Resume Builder"
  desc "Local resume editor with live PDF preview and machine-readability checks"
  homepage "https://github.com/dustinmichels/resume-builder"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on formula: "poppler"
  depends_on macos: :ventura

  app "Resume Builder.app"

  uninstall quit: "com.dustinmichels.resumebuilder"

  zap trash: [
    "~/Library/Application Support/resume-builder",
    "~/Library/Caches/com.dustinmichels.resumebuilder",
    "~/Library/Caches/resume-builder",
    "~/Library/Logs/Resume Builder",
    "~/Library/WebKit/com.dustinmichels.resumebuilder",
  ]
end
