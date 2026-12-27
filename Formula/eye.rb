class Eye < Formula
  desc "Browse and search local coding agent sessions"
  homepage "https://github.com/dylankyc/eye"
  if OS.mac?
    url "https://github.com/dylankyc/eye/releases/download/v0.2.5/eye-aarch64-apple-darwin.tar.gz"
    sha256 "838a4bbc5268713e1cb21abb6874be16c43da147eda85488c69c221882aa4b9b"
  elsif Hardware::CPU.arm?
    url "https://github.com/dylankyc/eye/releases/download/v0.2.5/eye-aarch64-unknown-linux-musl.tar.gz"
    sha256 "4edc62233769dd981677031f6357ca273859d401f91adde5669cb40244488bfd"
  else
    url "https://github.com/dylankyc/eye/releases/download/v0.2.5/eye-x86_64-unknown-linux-musl.tar.gz"
    sha256 "bb6df15fdcdf11de27f5f814c9e71861f187b857755f247f5fae97ba11cecff3"
  end
  license :cannot_represent

  on_macos do
    depends_on arch: :arm
  end

  def install
    bin.install "eye"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eye --version")
  end
end
