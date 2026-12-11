class Fishtank < Formula
  desc "Aquarium in your terminal"
  homepage "https://github.com/gysahlgreene/fishtank"
  version "0.1.3"
  license "MIT"

  # The prebuilt binaries from the release, so installing needs no compiler.
  on_macos do
    on_arm do
      url "https://github.com/gysahlgreene/fishtank/releases/download/v0.1.3/fishtank-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "599d7fcfbccd2c731c64b94f19046d4d13583dffbea818edbe0c91951007da0e"
    end
    on_intel do
      url "https://github.com/gysahlgreene/fishtank/releases/download/v0.1.3/fishtank-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "455605008e2d0d6841ae76ee914486c15376939e91d6f4da6763eb885294aad0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gysahlgreene/fishtank/releases/download/v0.1.3/fishtank-v0.1.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "554c70567e5e7d94b61d55f56abea02b1f79566de835e3e23b5909622af4aa49"
    end
    on_intel do
      url "https://github.com/gysahlgreene/fishtank/releases/download/v0.1.3/fishtank-v0.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f7ba63919a3e1b30b8c3fc174fe35be8c5d78f4eac38b2b1479c4af24d7215e"
    end
  end

  def install
    bin.install "fishtank"
  end

  test do
    assert_match "fishtank #{version}", shell_output("#{bin}/fishtank --version")
  end
end
