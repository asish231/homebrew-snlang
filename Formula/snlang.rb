class Snlang < Formula
  desc "SNlang programming language compiler - built from scratch in ARM64 assembly"
  homepage "https://github.com/asish231/SN-Doshlang"
  url "https://github.com/asish231/SN-Doshlang/releases/download/v0.2.0/snc-macos-arm64-v0.2.0.zip"
  version "0.2.0"
  sha256 "536c90600634921e293134464b277aa6b0ffe78cdf00ba141a55d0d91b6ac455"
  
  license "custom"
  
  def install
    bin.install "snc"
    bin.install "sn"
  end
  
  test do
    (testpath/"test.sn").write("fn main() {\n    print(\"Hello from SNlang v0.2.0\")\n}")
    system "#{bin}/snc", "test.sn"
  end
end
