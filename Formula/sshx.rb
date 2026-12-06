class Sshx < Formula
  desc "Agent-native remote host execution over SSH"
  homepage "https://github.com/talkincode/sshx"
  version "0.25.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.25.0/sshx-darwin-arm64.tar.gz"
      sha256 "4878d678f08fd09df871a987266f9172e458577715a2596ebfa9a66b49e6ff12"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.25.0/sshx-darwin-amd64.tar.gz"
      sha256 "a3d62849f3b443d7a315b00502347e98894b9dbd4a0d625d849c2bde7fece6b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.25.0/sshx-linux-arm64.tar.gz"
      sha256 "df02c08ee37409efcde7a4df159fdb0e4dad4fe25e016c771af5b7aa30b09cc1"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.25.0/sshx-linux-amd64.tar.gz"
      sha256 "7d9c25920b0347c0f82a8c96e93e7be2ea63afbce0c02a8c99988256ee74e386"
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
