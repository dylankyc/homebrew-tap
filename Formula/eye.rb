class Eye < Formula
  desc "Browse and search local coding agent sessions"
  homepage "https://github.com/dylankyc/eye"
  if OS.mac?
    url "https://github.com/dylankyc/eye/releases/download/v0.2.3/eye-aarch64-apple-darwin.tar.gz"
    sha256 "43f5740533f3b236bc15a296a16780eac90f3d5da3b01079917b317d604faede"
  elsif Hardware::CPU.arm?
    url "https://github.com/dylankyc/eye/releases/download/v0.2.3/eye-aarch64-unknown-linux-musl.tar.gz"
    sha256 "aacb6e54c89952ef35d6f14092fac73a1a7e7a6ea7f28ebad2edbcb9c72e93b3"
  else
    url "https://github.com/dylankyc/eye/releases/download/v0.2.3/eye-x86_64-unknown-linux-musl.tar.gz"
    sha256 "b13b5683f9dd54a96fcaf9c85a7e0a1868c4817218c755ad19ac13520dc78bc0"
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
