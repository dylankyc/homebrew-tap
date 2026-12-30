# Generated for dylankyc/so binary releases.
cask "so-tauri" do
  version "0.2.1"
  sha256 "4ea72189031b5eaef6c493c7b38dd4d4dd5d7509048004587dd657c49bd17ee9"

  url "https://github.com/dylankyc/so/releases/download/v#{version}/so-#{version}-macos-universal.zip"
  name "so Tauri"
  desc "Search local files and folders with Tauri"
  homepage "https://github.com/dylankyc/so"

  depends_on macos: :ventura

  app "so-#{version}-macos-universal/so.app"
  binary "so-#{version}-macos-universal/so.app/Contents/MacOS/so-tauri"
end
