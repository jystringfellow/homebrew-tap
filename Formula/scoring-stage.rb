class ScoringStage < Formula
  desc "Run coding agents in isolated microVM sandboxes"
  homepage "https://github.com/jystringfellow/scoring-stage"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/scoring-stage/releases/download/v0.0.1-rc.11/stage_v0.0.1-rc.11_darwin_arm64.tar.gz"
      sha256 "a86fb7bd18f1eeb319ab1b8d510778385b6346613b0c7bf2938a90686be7cd59"
    else
      url "https://github.com/jystringfellow/scoring-stage/releases/download/v0.0.1-rc.11/stage_v0.0.1-rc.11_darwin_amd64.tar.gz"
      sha256 "f405d8540e8478db65ad92542d2cd3ecab33bc576adeb66c69569b41cb7edc10"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/scoring-stage/releases/download/v0.0.1-rc.11/stage_v0.0.1-rc.11_linux_arm64.tar.gz"
      sha256 "23f9847244e2a4a5e95211ece4e52b409ad950ee5aa9f65a19f240f70a7dad4e"
    else
      url "https://github.com/jystringfellow/scoring-stage/releases/download/v0.0.1-rc.11/stage_v0.0.1-rc.11_linux_amd64.tar.gz"
      sha256 "a05357dd7e2ab77f80b9c0c5ad8726f465e3b19132544c9eda71198fb8d70a12"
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
