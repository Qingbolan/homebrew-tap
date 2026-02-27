class Tide < Formula
  desc "Agent-first deterministic Git version coordinate CLI"
  homepage "https://github.com/Qingbolan/TideMark"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Qingbolan/TideMark/releases/download/v1.0.0/tidemark-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "bf10bb0af3cf6120055053907adfa8172011b7bcfa0ea182de8ee072d6f2c7b9"
    else
      odie "TideMark v1.0.0 does not yet ship an x86_64 macOS binary."
    end
  end

  def install
    bin.install "tide"
    bin.install "git-tide"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/tide --help")
    assert_match "Usage:", shell_output("#{bin}/git-tide --help")
  end
end
