class Snlang < Formula
  desc "SNlang programming language compiler - built from scratch in ARM64 assembly"
  homepage "https://github.com/asish231/SN-Doshlang"
  url "https://github.com/asish231/SN-Doshlang/releases/download/v0.2.1/snc-macos-arm64-v0.2.1.zip"
  version "0.2.1"
  # Updated hash to match the actual v0.2.1 release file
  sha256 "8d9d52ee2b90c18247a50b8003002e760539cbaf7aa82f48b14f71825961a7da"
  
  license "custom"
  
  def install
    # Install the main binary
    bin.install "snc"
    # Create 'sn' as a symlink to 'snc' so it doesn't fail if the file is missing in the zip
    bin.install_symlink "snc" => "sn"
  end
  
  test do
    (testpath/"test.sn").write("fn main() {\n    print(\"Hello from SNlang v0.2.1\")\n}")
    system "#{bin}/snc", "test.sn"
  end
end
