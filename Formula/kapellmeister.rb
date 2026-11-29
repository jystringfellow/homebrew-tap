class Kapellmeister < Formula
  desc "Conduct ensembles of coding agents through plan, implement, review and gate"
  homepage "https://github.com/jystringfellow/kapellmeister"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.11/km_v0.0.1-rc.11_darwin_arm64.tar.gz"
      sha256 "9e584cafeb287fc9bb860a4cd66039b2dae7f0d51c148701d073f1b8486ecc52"
    else
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.11/km_v0.0.1-rc.11_darwin_amd64.tar.gz"
      sha256 "d0f101aa1c431f747b47fc9668542e27021acd91f8c6bb047b205831b9adb227"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.11/km_v0.0.1-rc.11_linux_arm64.tar.gz"
      sha256 "0069685c4cdae9a79b63058ab1c73623a70566d97b3f10dc1ea66243f06274b4"
    else
      url "https://github.com/jystringfellow/kapellmeister/releases/download/v0.0.1-rc.11/km_v0.0.1-rc.11_linux_amd64.tar.gz"
      sha256 "0db21a26a01957948c2fbf40044181c547e4c7a1361f8fe669d5fc0a8f9fd756"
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
