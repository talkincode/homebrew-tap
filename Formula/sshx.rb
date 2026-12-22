class Sshx < Formula
  desc "Agent-native remote host execution over SSH"
  homepage "https://github.com/talkincode/sshx"
  version "0.27.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.27.0/sshx-darwin-arm64.tar.gz"
      sha256 "9123adf3d34f47135fbee0570130a64ad68a13b11888b964e3392283eb3d57c0"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.27.0/sshx-darwin-amd64.tar.gz"
      sha256 "0ff03d92a17a3010c72cb6b6f934dee240127c209171fd3b2a4e944fad010b02"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/talkincode/sshx/releases/download/v0.27.0/sshx-linux-arm64.tar.gz"
      sha256 "de96ae5c3c4188cafaef3662e1641bf3f25b4f6a0008ee84075f36e35ed358cd"
    else
      url "https://github.com/talkincode/sshx/releases/download/v0.27.0/sshx-linux-amd64.tar.gz"
      sha256 "6bc695640e96ebafe4710647adef346061397fcd988cba176121052a30ed5dee"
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
