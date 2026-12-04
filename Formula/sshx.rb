class Sshx < Formula
  desc "Agent-native remote host execution over SSH"
  homepage "https://github.com/talkincode/sshx"
  version "0.22.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.22.1/sshx-darwin-arm64.tar.gz"
      sha256 "d94570d1d94e789c346a5e0f625016be62efa8df32d4cda859b9be6e31b997d4"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.22.1/sshx-darwin-amd64.tar.gz"
      sha256 "744d67389a0296bf0562f7ecd66cf36f1e86edf0f386e5fd9953495cf8cc9406"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.22.1/sshx-linux-arm64.tar.gz"
      sha256 "a73245e40a386fbdcd99f70cb7f375f4bf31354ab12c5126f61a3baebd514c33"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.22.1/sshx-linux-amd64.tar.gz"
      sha256 "b4f9d45dbe06fccd27303b9f4fef73f79d0851efe56af7695edb290dfee8b907"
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
