class Fishtank < Formula
  desc "Fishtank in your terminal"
  homepage "https://github.com/gysahlgreene/fishtank"
  url "https://github.com/gysahlgreene/fishtank/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "50aaae0e33d8a31ebffec0aa43b3ca050c7de946079ed3cdf4a9413d2d9d1704"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "fishtank #{version}", shell_output("#{bin}/fishtank --version")
  end
end
