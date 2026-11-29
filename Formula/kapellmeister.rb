class Kapellmeister < Formula
  desc "Conduct ensembles of coding agents through plan, implement, review and gate"
  homepage "https://github.com/jystringfellow/kapellmeister"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.10/km_v0.0.1-rc.10_darwin_arm64.tar.gz"
      sha256 "659b506903c919cd6c92fc6c0f0cc9d8e35ab8303ce026767c7f3055c979b80f"
    else
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.10/km_v0.0.1-rc.10_darwin_amd64.tar.gz"
      sha256 "261c2ed2d956702694dc32d79f71da2f9b430df3554dc41cec2a2ea2c15f1efb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.10/km_v0.0.1-rc.10_linux_arm64.tar.gz"
      sha256 "00e42acc90f38174aef8d49bab986a849fba56ea6e5bacf8c995cfa909d5965d"
    else
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.10/km_v0.0.1-rc.10_linux_amd64.tar.gz"
      sha256 "57404d10c6a43b9e972f66d1e1167945376ef4b60d8888bd798e36d8c9804215"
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
