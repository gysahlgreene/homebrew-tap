class Fishtank < Formula
  desc "Fishtank in your terminal"
  homepage "https://github.com/gysahlgreene/fishtank"
  url "https://github.com/gysahlgreene/fishtank/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "f12443203ea12f3cbe43353bd7e17b51b78ca731be505475b48d09b30fe37aee"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "fishtank #{version}", shell_output("#{bin}/fishtank --version")
  end
end
