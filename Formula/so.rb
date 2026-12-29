# Generated for dylankyc/so binary releases.
class So < Formula
  desc "Search local files and folders by name"
  homepage "https://github.com/dylankyc/so"
  version "0.2.0"

  on_macos do
    url "https://github.com/dylankyc/so/releases/download/v0.2.0/so-0.2.0-macos-universal.zip"
    sha256 "4d8e3fa30970c6bd22704e7403788060fb775c3b5deb35791388d9bd12568019"
    depends_on macos: :ventura
  end

  on_linux do
    on_arm do
      url "https://github.com/dylankyc/so/releases/download/v0.2.0/so-0.2.0-linux-arm64.tar.gz"
      sha256 "e09b9dd4f16d598f14d659fcf82339f8061e10f8513e177e36a590b19e58a917"
    end
    on_intel do
      url "https://github.com/dylankyc/so/releases/download/v0.2.0/so-0.2.0-linux-amd64.tar.gz"
      sha256 "762d136d6bebd91d0900c87647deb9ea91dd780f22cb251d7269f9595183eb7b"
    end
  end

  def install
    bin.install "so", "so-tui"
    pkgshare.install "START_HERE.txt", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/so --version")
    assert_match version.to_s, shell_output("#{bin}/so-tui --version")
  end
end
