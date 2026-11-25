class Sshx < Formula
  desc "Agent-native remote host execution over SSH"
  homepage "https://github.com/talkincode/sshx"
  version "0.21.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.21.0/sshx-darwin-arm64.tar.gz"
      sha256 "3e2e6f7e57be047ebf966ecc296c54562b9659b5394425bfc7c82739b8be63d4"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.21.0/sshx-darwin-amd64.tar.gz"
      sha256 "12e2f65b681423a5784fc878835c2b7e5fc8f673cd84e313b0fdbf9200027996"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.21.0/sshx-linux-arm64.tar.gz"
      sha256 "df396c7d5277601a570a366cdb84de538b5d144d183f46b78e2685ccc583ea76"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.21.0/sshx-linux-amd64.tar.gz"
      sha256 "50acbf6b12c74e14c08613bea518c45e3994f7c5dccc9c3572dfdad12fd4c369"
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
