class Fishtank < Formula
  desc "Fishtank in your terminal"
  homepage "https://github.com/gysahlgreene/fishtank"
  url "https://github.com/gysahlgreene/fishtank/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6f44541373b4389bc5a0e548854fee241348423ac1124ac6261a96edacb3d4fc"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "fishtank #{version}", shell_output("#{bin}/fishtank --version")
  end
end
