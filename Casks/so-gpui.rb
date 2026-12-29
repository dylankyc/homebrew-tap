# Generated for dylankyc/so binary releases.
cask "so-gpui" do
  version "0.2.0"
  sha256 "4d8e3fa30970c6bd22704e7403788060fb775c3b5deb35791388d9bd12568019"

  url "https://github.com/dylankyc/so/releases/download/v#{version}/so-#{version}-macos-universal.zip"
  name "so GPUI"
  desc "Search local files and folders with GPUI"
  homepage "https://github.com/dylankyc/so"

  conflicts_with cask: "dylankyc/tap/so-desktop"
  depends_on macos: :ventura

  app "so-#{version}-macos-universal/so GPUI.app"
  binary "so-#{version}-macos-universal/so GPUI.app/Contents/MacOS/so-gpui"
end
