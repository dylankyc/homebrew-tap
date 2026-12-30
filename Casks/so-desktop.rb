# Generated for dylankyc/so binary releases.
cask "so-desktop" do
  version "0.2.1"
  sha256 "4ea72189031b5eaef6c493c7b38dd4d4dd5d7509048004587dd657c49bd17ee9"

  url "https://github.com/dylankyc/so/releases/download/v#{version}/so-#{version}-macos-universal.zip"
  name "so"
  desc "Search local files and folders with Tauri, GPUI, or Makepad"
  homepage "https://github.com/dylankyc/so"

  depends_on cask: "dylankyc/tap/so-gpui"
  depends_on cask: "dylankyc/tap/so-makepad"
  depends_on cask: "dylankyc/tap/so-tauri"
  depends_on macos: :ventura

  binary "#{appdir}/so.app/Contents/MacOS/so-tauri", target: "so-desktop"
end
