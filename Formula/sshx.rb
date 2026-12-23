class Sshx < Formula
  desc "Agent-Native Execution Toolkit for Hosts and Devices"
  homepage "https://github.com/talkincode/sshx"
  version "0.31.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.31.0/sshx-darwin-arm64.tar.gz"
      sha256 "45a7f09cdb1d7f134110e6f34c66f92edb236c7ec0a87ceb6e48ecc826805d63"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.31.0/sshx-darwin-amd64.tar.gz"
      sha256 "3ed2a932198c73d8a9d9ca0847f1f1a0c0d19eed414c306e63df8b80b59adc75"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.31.0/sshx-linux-arm64.tar.gz"
      sha256 "2781165141717e3da93fec2a3de1b2230bac05a9508f33a8e7d76c9102cea045"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.31.0/sshx-linux-amd64.tar.gz"
      sha256 "b97b323e4a81e9e7d4e827c85223d3eda647f5058ef7503e6caf9dba4944dfbc"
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
