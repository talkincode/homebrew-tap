class Sshx < Formula
  desc "Agent-native remote host execution over SSH"
  homepage "https://github.com/talkincode/sshx"
  version "0.26.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.26.0/sshx-darwin-arm64.tar.gz"
      sha256 "5bd3dbca49626b9ddefb4f9f05e6c2216f91f61343782dedac524e7502bfb795"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.26.0/sshx-darwin-amd64.tar.gz"
      sha256 "2c5bac2010c7a9f722a7c807a3934c64c535c86c2ecabba7106191d5a5b99bc9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.26.0/sshx-linux-arm64.tar.gz"
      sha256 "f1cc02a5d6e07849ae21d42267b568c4020dd5b9da03197a49fad23e070297e0"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.26.0/sshx-linux-amd64.tar.gz"
      sha256 "cab82583d4c9811197050637ad26ce860a0141b423d08afae89bc1bb8ef162d1"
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
