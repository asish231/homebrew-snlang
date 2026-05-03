class Snlang < Formula
  desc "SNlang programming language compiler - built from scratch in ARM64 assembly"
  homepage "https://github.com/asish231/SN-Doshlang"
  url "https://github.com/asish231/SN-Doshlang/releases/download/v0.1.1/snc-macos-arm64-v0.1.1.zip"
  version "0.1.1"
  sha256 "de8ad832d766d85caa018c4b6f6b662d602896410c665d67cde70c2460efd98d"
  
  license "custom"
  def install
    bin.install "snc"
  end
  test do
    (testpath/"test.sn").write("fn main() -> i64 {\n    return 0\n}")
    system "#{bin}/snc", "test.sn"
  end
end
