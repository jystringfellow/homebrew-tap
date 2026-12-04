class ScoringStage < Formula
  desc "Run coding agents in isolated microVM sandboxes"
  homepage "https://github.com/jystringfellow/scoring-stage"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/scoring-stage/releases/download/v0.0.1-rc.12/stage_v0.0.1-rc.12_darwin_arm64.tar.gz"
      sha256 "d390c2a3e1413570426fb4f970983ad172751d60b43692a4a5f0c244a2077dbd"
    else
      url "https://github.com/jystringfellow/scoring-stage/releases/download/v0.0.1-rc.12/stage_v0.0.1-rc.12_darwin_amd64.tar.gz"
      sha256 "d1c6bf4d95631208f2d3edf9ed93956c752d9e460cf33400d993bff1fbcc7e4b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/scoring-stage/releases/download/v0.0.1-rc.12/stage_v0.0.1-rc.12_linux_arm64.tar.gz"
      sha256 "bebd52ca475d608135fe580cd0004d262ed47337bcc452a4518238bc8f1571c4"
    else
      url "https://github.com/jystringfellow/scoring-stage/releases/download/v0.0.1-rc.12/stage_v0.0.1-rc.12_linux_amd64.tar.gz"
      sha256 "1ae0699aeea806c0aee6daee8b9825ac28dfff775ed15dddcf2de382c0d98f25"
    end
  end

  def install
    bin.install "stage"
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      stage drives Docker Sandboxes through the sbx command, which is installed separately.
      Run `stage setup` to check this machine.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stage --version")
  end
end
