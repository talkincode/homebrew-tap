class Sshx < Formula
  desc "Agent-Native Execution Toolkit for Hosts and Devices"
  homepage "https://github.com/talkincode/sshx"
  version "0.32.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.32.0/sshx-darwin-arm64.tar.gz"
      sha256 "e13e289f996e21742ddf95e8b2e5dec5ab44f7d5138f223b498fce3ab6d968cb"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.32.0/sshx-darwin-amd64.tar.gz"
      sha256 "61e2af127430854cc086ff700d0f92952ca838425b602d316da4a0b3701548ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.32.0/sshx-linux-arm64.tar.gz"
      sha256 "bb94976ae49a05486d39b0847c7c98b370f3efde8322aa581f16af0873d59d63"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.32.0/sshx-linux-amd64.tar.gz"
      sha256 "4ebc9a15d29fdd13aebc835e774a12e80e29a69c36edbf86008a3946e4088f4b"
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
