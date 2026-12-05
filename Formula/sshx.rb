class Sshx < Formula
  desc "Agent-native remote host execution over SSH"
  homepage "https://github.com/talkincode/sshx"
  version "0.23.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.23.0/sshx-darwin-arm64.tar.gz"
      sha256 "dcfd26c4f1da663e55b0ee1d2778f36f2770753dbdc8105856065d08757e4913"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.23.0/sshx-darwin-amd64.tar.gz"
      sha256 "e8606d3596bd687fbb32be2dc41226c4ceaafa5208e6fa2bf693f498aa5ff226"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.23.0/sshx-linux-arm64.tar.gz"
      sha256 "613bd061402e1f37459a5778d5c967ac4234266d7476142fed92895c457a10c0"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.23.0/sshx-linux-amd64.tar.gz"
      sha256 "06c09fc7ddeed84503763cc0923afbe620a92a190bc9e13965a9f1dec2e0617b"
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
