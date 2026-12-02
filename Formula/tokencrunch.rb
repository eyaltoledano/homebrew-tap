class Tokencrunch < Formula
  desc "Fast Rust context optimizer, Code Mode MCP, offline Ettin-17M ONNX reranker, and cache-aware proxy for AI coding agents"
  homepage "https://github.com/eyaltoledano/tokencrunch"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eyaltoledano/tokencrunch/releases/download/v1.1.0/tokencrunch-darwin-arm64"
      sha256 "a8af33ddfa467c2a528e75adb35cc6a21a536d7713f3b1f490e67601382d8481"
    else
      url "https://github.com/eyaltoledano/tokencrunch/releases/download/v1.1.0/tokencrunch-darwin-x64"
      sha256 "3970c7f7d9c55fc699505010196cfe13c64fd74143c7ef71324cf5e38f0b7838"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eyaltoledano/tokencrunch/releases/download/v1.1.0/tokencrunch-linux-arm64"
      sha256 "33a74c53a5718b6d8e28ce7dd02191e7e4b5ed29218d8b48621305a008a8bc81"
    else
      url "https://github.com/eyaltoledano/tokencrunch/releases/download/v1.1.0/tokencrunch-linux-x64"
      sha256 "d27097c20f0c61e82655ed08e7716eaf2184de6e87bad3cf469df64f90917a24"
    end
  end

  def install
    bin_file = Dir["tokencrunch-*"].first
    bin.install bin_file => "tokencrunch"
  end

  test do
    assert_match "tokencrunch 1.1.0", shell_output("#{bin}/tokencrunch --version")
  end
end
