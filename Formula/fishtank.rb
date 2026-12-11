class Fishtank < Formula
  desc "Aquarium in your terminal"
  homepage "https://github.com/gysahlgreene/fishtank"
  version "0.1.2"
  license "MIT"

  # The prebuilt binaries from the release, so installing needs no compiler.
  on_macos do
    on_arm do
      url "https://github.com/gysahlgreene/fishtank/releases/download/v0.1.2/fishtank-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "b295c05ffb0e916588db684bf3df8856e8236af36b86b8b367003aa6917dbc13"
    end
    on_intel do
      url "https://github.com/gysahlgreene/fishtank/releases/download/v0.1.2/fishtank-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "8609acd13f2b92e3d458bca15a5190ca06e548eafde3f253fdc2ef7b287f0a51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gysahlgreene/fishtank/releases/download/v0.1.2/fishtank-v0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c9205d9a46efd50bc8a4f5327bd9bb19524ad3a2327d44ba987395332afdb935"
    end
    on_intel do
      url "https://github.com/gysahlgreene/fishtank/releases/download/v0.1.2/fishtank-v0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3ff668d171047d45c1f77daddead331d2018c9117400a6831422a6fb933180dc"
    end
  end

  def install
    bin.install "fishtank"
  end

  test do
    assert_match "fishtank #{version}", shell_output("#{bin}/fishtank --version")
  end
end
