class Sshx < Formula
  desc "Agent-native remote host execution over SSH"
  homepage "https://github.com/talkincode/sshx"
  version "0.30.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.30.0/sshx-darwin-arm64.tar.gz"
      sha256 "a4e1bfd1f85610f16616080b382d9313c2999f3e4bd00201af7eac9dd67cd372"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.30.0/sshx-darwin-amd64.tar.gz"
      sha256 "363c33fee62f430b26e66099d01dd18129682835f49ceb2fe5c0a8993603bca9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.30.0/sshx-linux-arm64.tar.gz"
      sha256 "072f813b2b6bcf3be62c5de14432b1d2a91a5d72df2b2e514f29b15a7d846f24"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.30.0/sshx-linux-amd64.tar.gz"
      sha256 "2e8ba63b1846f14570be310bd7fa893d410957ad691f07132e8693d1dac3e568"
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
