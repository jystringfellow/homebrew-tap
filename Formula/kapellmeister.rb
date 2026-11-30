class Kapellmeister < Formula
  desc "Conduct ensembles of coding agents through plan, implement, review and gate"
  homepage "https://github.com/jystringfellow/kapellmeister"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.12/km_v0.0.1-rc.12_darwin_arm64.tar.gz"
      sha256 "8d729419cfa77c7d9f879ab0163a53f0deec993f287b4fd18c4e0a6f15949a6d"
    else
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.12/km_v0.0.1-rc.12_darwin_amd64.tar.gz"
      sha256 "7cdb50c4b3ab599a5a02c60ae4c347d3d6ef443ad14659e2967d97588a37b2ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.12/km_v0.0.1-rc.12_linux_arm64.tar.gz"
      sha256 "cf2de7fdab8479b15ba5257d5d7989e2029c32deba0a9657bd8dbd3606ca4719"
    else
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.12/km_v0.0.1-rc.12_linux_amd64.tar.gz"
      sha256 "6b10d8f6b3e9336f5ca609024c6d1a4be787b6b44fa375d1a0126963faad13c7"
    end
  end

  def install
    bin.install "km"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/km version")
  end
end
