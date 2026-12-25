class Eye < Formula
  desc "Browse and search local coding agent sessions"
  homepage "https://github.com/dylankyc/eye"
  if OS.mac?
    url "https://github.com/dylankyc/eye/releases/download/v0.2.4/eye-aarch64-apple-darwin.tar.gz"
    sha256 "be1acc40b02603c446e2f5d30f4e508d3eddd9061c9d5b03f37c29f0e17fb912"
  elsif Hardware::CPU.arm?
    url "https://github.com/dylankyc/eye/releases/download/v0.2.4/eye-aarch64-unknown-linux-musl.tar.gz"
    sha256 "add5030f57dc22aa4549e456bf71d71c5433e2dc4deffaa0584b73ee83068ff6"
  else
    url "https://github.com/dylankyc/eye/releases/download/v0.2.4/eye-x86_64-unknown-linux-musl.tar.gz"
    sha256 "eaae400d3057e0092995aa21bbe81266620c5b1908eb5a3a5d8330993868f5af"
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
