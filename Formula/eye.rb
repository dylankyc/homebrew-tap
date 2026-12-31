class Eye < Formula
  desc "Browse and search local coding agent sessions"
  homepage "https://github.com/dylankyc/eye"
  if OS.mac?
    url "https://github.com/dylankyc/eye/releases/download/v0.2.9/eye-aarch64-apple-darwin.tar.gz"
    sha256 "86c4271f6c81eeddf1490c48463baca4e48c071e7135cf0fecc40f6030230498"
  elsif Hardware::CPU.arm?
    url "https://github.com/dylankyc/eye/releases/download/v0.2.9/eye-aarch64-unknown-linux-musl.tar.gz"
    sha256 "fd660a9b02b1e787ade2e772a5045494970d407449457d0dd3d57e7be1c6da86"
  else
    url "https://github.com/dylankyc/eye/releases/download/v0.2.9/eye-x86_64-unknown-linux-musl.tar.gz"
    sha256 "2229ccefbe529e3ebf3f5a706a0f8e13e1b7b534ebae34d97f5fdeb19de59fdf"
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
