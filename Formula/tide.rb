class Tide < Formula
  desc "Agent-first deterministic Git version coordinate CLI"
  homepage "https://github.com/Qingbolan/TideMark"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Qingbolan/TideMark/releases/download/v0.1.0/tidemark-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "68f59c7d202c6b452bfed51d038ecb0d33963920c57e0713fb9d652af9f57130"
    else
      odie "TideMark v0.1.0 does not yet ship an x86_64 macOS binary."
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
