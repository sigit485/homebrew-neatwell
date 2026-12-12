cask "neatwell" do
  version "0.1.0"
  sha256 "b5783faa7133eded01c24f9e3e3f5db6d3fdff9b7ebd0d57790744f01a8720e5"

  url "https://github.com/sigit485/neatwell/releases/download/v#{version}/Neatwell-#{version}.zip"
  name "Neatwell"
  desc "Local AI file organizer with a Finder extension"
  homepage "https://github.com/sigit485/neatwell"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Neatwell.app"

  zap trash: [
    "~/Library/Containers/app.neatwell.mac",
    "~/Library/Containers/app.neatwell.mac.FinderSync",
  ]

  caveats <<~EOS
    Neatwell #{version} is not notarized yet. macOS blocks the first launch:
    open it once, then go to System Settings > Privacy & Security and click Open Anyway.

    Turn on the Finder button in System Settings > General > Login Items & Extensions.
  EOS
end
