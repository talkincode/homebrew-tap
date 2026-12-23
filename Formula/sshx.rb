class Sshx < Formula
  desc "Agent-native remote host execution over SSH"
  homepage "https://github.com/talkincode/sshx"
  version "0.29.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.29.0/sshx-darwin-arm64.tar.gz"
      sha256 "7328ff586f6c3d983e734d425965b0ad6a14d7d5801e55c4f9b6cc84d623092f"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.29.0/sshx-darwin-amd64.tar.gz"
      sha256 "34069a991210b2d1eec7bc9c3d2f82620b0334e2090550b624712c4ef427681a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.29.0/sshx-linux-arm64.tar.gz"
      sha256 "8038ea61055e3cd4242cd28f2a224fb80f684c8f81db6a52d2e80947ca727449"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.29.0/sshx-linux-amd64.tar.gz"
      sha256 "26a16e04938bdfc3d429cae628e51128040d5661132f14d55beca0b4491a3437"
    end
  end

  def install
    # Each archive contains a single, platform-suffixed binary
    # (e.g. sshx-darwin-arm64); rename it to the plain "sshx" command.
    bin.install Dir["sshx-*"].first => "sshx"
  end

  def caveats
    <<~EOS
      Install or update the matching Agent skill after installation:
        sshx skill install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshx --version")
    output = shell_output("#{bin}/sshx skill install --dir=#{testpath}/skills/sshx --json --no-audit")
    assert_match '"status":"installed"', output
    assert_predicate testpath/"skills/sshx/SKILL.md", :exist?
  end
end
