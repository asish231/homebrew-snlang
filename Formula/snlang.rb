class Snlang < Formula
  desc "SNlang programming language compiler - built from scratch in ARM64 assembly"
  homepage "https://github.com/asish231/SN-Doshlang"
  url "https://github.com/asish231/SN-Doshlang/releases/download/v0.2.1/snc-macos-arm64-v0.2.1.zip"
  version "0.2.1"
  sha256 "1e9513b4b97c006fd45782ac3af9c4eb0f0e38912fe0ccdaba892b12a7532831"
  
  license "custom"
  
  def install
    bin.install "snc"
    bin.install "sn"
  end
  
  test do
    (testpath/"test.sn").write("fn main() {\n    print(\"Hello from SNlang v0.2.1\")\n}")
    system "#{bin}/snc", "test.sn"
  end
end
