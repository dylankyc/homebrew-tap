# Generated for dylankyc/so binary releases.
cask "so-makepad" do
  version "0.2.0"
  sha256 "4d8e3fa30970c6bd22704e7403788060fb775c3b5deb35791388d9bd12568019"

  url "https://github.com/dylankyc/so/releases/download/v#{version}/so-#{version}-macos-universal.zip"
  name "so Makepad"
  desc "Search local files and folders with Makepad"
  homepage "https://github.com/dylankyc/so"

  depends_on macos: :ventura

  app "so-#{version}-macos-universal/so Makepad.app"
  binary "so-#{version}-macos-universal/so Makepad.app/Contents/MacOS/so-makepad"
end
