class Snlang < Formula
  desc "SNlang programming language compiler - built from scratch in ARM64 assembly"
  homepage "https://github.com/asish231/SN-Doshlang"
  url "https://github.com/asish231/SN-Doshlang/releases/download/v0.1.0/snc-macos-arm64-v0.1.0.zip"
  version "0.1.1"
  sha256 "4981627dae5729209ce4aac363dbc8c61665ea06b14bd2575bf31d62f6e73e4a"
  
  license "custom"

  def install
    bin.install "snc"
  end

  test do
    (testpath/"test.sn").write("fn main() { print(42) }")
    system "#{bin}/snc", "test.sn"
  end
end
