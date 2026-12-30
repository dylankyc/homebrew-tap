class Eye < Formula
  desc "Browse and search local coding agent sessions"
  homepage "https://github.com/dylankyc/eye"
  if OS.mac?
    url "https://github.com/dylankyc/eye/releases/download/v0.2.8/eye-aarch64-apple-darwin.tar.gz"
    sha256 "d6d66f63b044201e9f3fa29a88ec741591fb92b50a03b3ae1b92eb859fc1f50a"
  elsif Hardware::CPU.arm?
    url "https://github.com/dylankyc/eye/releases/download/v0.2.8/eye-aarch64-unknown-linux-musl.tar.gz"
    sha256 "b0aab9e3028e5e7d994f6a8e6bd942cd0fb3b4c19cee2169ed8915f7146c2e29"
  else
    url "https://github.com/dylankyc/eye/releases/download/v0.2.8/eye-x86_64-unknown-linux-musl.tar.gz"
    sha256 "7f9b03e1aba3716c7fc004aa717e7101278efcf7f49905187ba60219eb7a963e"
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
