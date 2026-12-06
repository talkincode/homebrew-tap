class Sshx < Formula
  desc "Agent-native remote host execution over SSH"
  homepage "https://github.com/talkincode/sshx"
  version "0.24.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.24.0/sshx-darwin-arm64.tar.gz"
      sha256 "9cddcc6cee667b32de8e6ad8f63daf5157b47a5a09a7611717128c798e3da25d"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.24.0/sshx-darwin-amd64.tar.gz"
      sha256 "427d224ae087c5290c105a6e3cf44f409e5996ceee56720082266575b8005b5b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.24.0/sshx-linux-arm64.tar.gz"
      sha256 "a93ac4ce36ee2028d650cb024b8387b6c8eda2da50bfa9463df6062202bbec30"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.24.0/sshx-linux-amd64.tar.gz"
      sha256 "0da2f69f29ea0ca5958ee89a9bc13b87d0a2bda12998309a01db07e4a2496d5a"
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
