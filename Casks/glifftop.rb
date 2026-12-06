cask "glifftop" do
  version "0.1.0-alpha.1"
  sha256 "a261a6e72f93590de0a58ddc9e3b4e80c803db441dfc3d1d3c532d1862ab9579"

  url "https://github.com/cbyrd01/glifftop/releases/download/v#{version}/Glifftop-#{version}.dmg"
  name "Glifftop"
  desc "Unofficial native client for Gliff, the remote desktop for Hyprland"
  homepage "https://github.com/cbyrd01/glifftop"

  # Releases are pre-releases for now, which the default strategy skips.
  livecheck do
    url :url
    strategy :github_releases do |json|
      json.map do |release|
        next if release["draft"]

        release["tag_name"]&.delete_prefix("v")
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Glifftop.app"

  zap trash: [
    "~/Library/Application Support/Glifftop",
    "~/Library/Application Support/io.github.cbyrd01.Glifftop",
    "~/Library/Caches/Glifftop",
    "~/Library/Logs/Glifftop",
    "~/Library/Preferences/io.github.cbyrd01.Glifftop.plist",
    "~/Library/Saved Application State/io.github.cbyrd01.Glifftop.savedState",
  ]
end
