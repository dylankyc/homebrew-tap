# Generated for dylankyc/so binary releases.
class SoTui < Formula
  desc "Interactive terminal picker for local files and folders"
  homepage "https://github.com/dylankyc/so"
  version "0.2.1"

  on_macos do
    url "https://github.com/dylankyc/so/releases/download/v0.2.1/so-0.2.1-macos-universal.zip"
    sha256 "4ea72189031b5eaef6c493c7b38dd4d4dd5d7509048004587dd657c49bd17ee9"
    depends_on macos: :ventura
  end

  on_linux do
    on_arm do
      url "https://github.com/dylankyc/so/releases/download/v0.2.1/so-0.2.1-linux-arm64.tar.gz"
      sha256 "4d14fd4dd7dcd1004d6f54bceb002f196c54da2ec10f552b9c58f6341e12832e"
    end
    on_intel do
      url "https://github.com/dylankyc/so/releases/download/v0.2.1/so-0.2.1-linux-amd64.tar.gz"
      sha256 "9f6047e060572f34e4ed8fc850a4a917670cafa3e446271e5014e068b6da44ad"
    end
  end

  def install
    bin.install "so-tui"
    pkgshare.install "START_HERE.txt", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/so-tui --version")
  end
end
