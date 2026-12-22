class Sshx < Formula
  desc "Agent-native remote host execution over SSH"
  homepage "https://github.com/talkincode/sshx"
  version "0.28.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.28.0/sshx-darwin-arm64.tar.gz"
      sha256 "2d3784b06bd94ac62aa2f80689b3f2be8e777d27e5679769f251204b45217872"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.28.0/sshx-darwin-amd64.tar.gz"
      sha256 "45827cba94c73efab3969dea98c75e021aa931ce99ebfdfbc8bb193a388a2207"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.28.0/sshx-linux-arm64.tar.gz"
      sha256 "58fc71ca7ae92f44dcf2cc7e1630d8b2682f9ec19882081272277169d78ef69f"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.28.0/sshx-linux-amd64.tar.gz"
      sha256 "a5bbd39e2c047c2c4bc4e1cfc5c5921d23c671e73382291414d8d39ba8181f5d"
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
