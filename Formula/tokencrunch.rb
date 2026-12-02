class Tokencrunch < Formula
  desc "Fast Rust context optimizer, Code Mode MCP, offline Ettin-17M ONNX reranker, and cache-aware proxy for AI coding agents"
  homepage "https://github.com/eyaltoledano/tokencrunch"
  version "1.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eyaltoledano/tokencrunch/releases/download/v1.1.1/tokencrunch-darwin-arm64"
      sha256 "ff4aec8748ac9ccfe6e8353573b750a88eebe900b6a9feb225ae9d3547b57490"
    else
      url "https://github.com/eyaltoledano/tokencrunch/releases/download/v1.1.1/tokencrunch-darwin-x64"
      sha256 "3b82895dbd4c8e3a67dccba4d198ca7ac9c204190a2eb001ac945237a3e09335"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eyaltoledano/tokencrunch/releases/download/v1.1.1/tokencrunch-linux-arm64"
      sha256 "8fe356cf64c956cd42cdc14f87caa34cc5b6b3655c29e33317ee722aab7d17df"
    else
      url "https://github.com/eyaltoledano/tokencrunch/releases/download/v1.1.1/tokencrunch-linux-x64"
      sha256 "36450f663a030acb9b7a61b501ae5b05df382670a6b8ae1e83cbe5c8f37e7e79"
    end
  end

  def install
    bin_file = Dir["tokencrunch-*"].first
    bin.install bin_file => "tokencrunch"
  end

  test do
    assert_match "tokencrunch 1.1.1", shell_output("#{bin}/tokencrunch --version")
  end
end
