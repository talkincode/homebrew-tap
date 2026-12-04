class Sshx < Formula
  desc "Agent-native remote host execution over SSH"
  homepage "https://github.com/talkincode/sshx"
  version "0.22.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.22.0/sshx-darwin-arm64.tar.gz"
      sha256 "56f8b681c7b8990e5b31828215110683890e80a89e049bb8e542ed43ad07c96c"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.22.0/sshx-darwin-amd64.tar.gz"
      sha256 "45d7edd63bd5169b0728812239cdb96b417e67febd7135c7847d9195d7b0f9f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.22.0/sshx-linux-arm64.tar.gz"
      sha256 "224f740b2d3b5c9f0f476f2a33a8b08d0a6c2a62791db0015cc10ae0d03bf819"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.22.0/sshx-linux-amd64.tar.gz"
      sha256 "cc2df893efc64e71ac41d5987c01412be3633b303dccc02ce36f57ef14d3522b"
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
