cask "nido" do
  version "1.0.1"
  sha256 "548ac81d12b838c9305803b18f383bb52fdda7cd4f57e82ee6c110196a8fd29b"

  url "https://github.com/Clempllg/Nido/releases/download/v#{version}/Nido_#{version}_aarch64.dmg",
      verified: "github.com/Clempllg/Nido/"
  name "Nido"
  desc "Discover, download and chat with local LLMs, rated for your hardware"
  homepage "https://github.com/Clempllg/Nido"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Nido.app"

  # Nido is not signed or notarized yet: clear the quarantine flag so macOS opens it.
  # Remove this block once releases are notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Nido.app"]
  end

  zap trash: [
    "~/Library/Application Support/io.github.clempellegry.nido",
    "~/Library/Logs/io.github.clempellegry.nido",
  ]
end
