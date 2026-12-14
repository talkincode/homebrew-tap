class Scoot < Formula
  desc "Fast, <1 MB pure-static local AI agent CLI & TUI in pure Zig"
  homepage "https://github.com/talkincode/scoot"
  version "0.10.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/scoot/releases/download/v0.10.1/scoot-v0.10.1-macos-arm64.tar.gz"
      sha256 "b2a125d5b694c1b22172badaba130f09960f4a94df8916244c7698bb8c47e8d1"
    else
      url "https://github.com/talkincode/scoot/releases/download/v0.10.1/scoot-v0.10.1-macos-amd64.tar.gz"
      sha256 "ad531a7fa657ac1d3af035e398299d200eb6a9002ae38bb1fbc44996c252a744"
    end
  end

  def install
    bin.install "scoot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scoot --version")
  end
end
