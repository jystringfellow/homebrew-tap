class Workgraph < Formula
  desc "Local-first substrate for personal work intelligence"
  homepage "https://workgraph.pages.dev"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/workgraph/releases/download/v0.8.0/workgraph_0.8.0_darwin_arm64.tar.gz"
      sha256 "d36b82341df7e40e701b81871031b15c682358561e420879c43a00320589d0a7"
    else
      url "https://github.com/jystringfellow/workgraph/releases/download/v0.8.0/workgraph_0.8.0_darwin_amd64.tar.gz"
      sha256 "32e39f298daf9cbb5ec6fc101dd1c6f2294654b16be6488603940f0d54b1ba4e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jystringfellow/workgraph/releases/download/v0.8.0/workgraph_0.8.0_linux_arm64.tar.gz"
      sha256 "c3bf87fb5e15d48ac5efca3cdee08c4af90607a09f10a417c6c613511cdb9ee5"
    else
      url "https://github.com/jystringfellow/workgraph/releases/download/v0.8.0/workgraph_0.8.0_linux_amd64.tar.gz"
      sha256 "656e8626c3e98b1d3a3f6bd749e9dc3397485a65b817ac3a2f5c1fd1527a94ea"
    end
  end

  def install
    bin.install "workgraph"
  end

  test do
    assert_match "workgraph v#{version}", shell_output("#{bin}/workgraph version")
  end
end
