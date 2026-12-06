class PolinriderScanner < Formula
  desc "Detect and clean up after the PolinRider supply-chain campaign"
  homepage "https://github.com/meSingh/polinrider-scanner"
  version "4.0.0"
  license "MIT"

  # One prebuilt binary per platform, from the signed release. Each archive
  # carries the binary with its indicator set (ioc/) beside it.
  on_macos do
    on_arm do
      url "https://github.com/meSingh/polinrider-scanner/releases/download/v4.0.0/polinrider-v4.0.0-macos-arm64.tar.gz"
      sha256 "893c2b9229e830f728a53e42cf4e0b01847419276c5eb0bc50092e1f65ce91f4"
    end
    on_intel do
      url "https://github.com/meSingh/polinrider-scanner/releases/download/v4.0.0/polinrider-v4.0.0-macos-x86_64.tar.gz"
      sha256 "d7dd157b32d9696828463f6bebaaa1c667dbfa695f9a4ec4df8e412c73327ff2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meSingh/polinrider-scanner/releases/download/v4.0.0/polinrider-v4.0.0-linux-arm64.tar.gz"
      sha256 "c360d6752395e6091d0eb1c31cee4adc8dc2265f1bde3eabc86a0c4ed6acc120"
    end
    on_intel do
      url "https://github.com/meSingh/polinrider-scanner/releases/download/v4.0.0/polinrider-v4.0.0-linux-x86_64.tar.gz"
      sha256 "a097494c989f4a58623c9803b9d028d6a22800850882e1048b87ef8b4d95902d"
    end
  end

  def install
    # The binary resolves its own real path and looks for share/polinrider/ioc
    # above it, so the indicators go there and bin gets the binary itself.
    bin.install "polinrider"
    (share/"polinrider").install "ioc"
    doc.install "DISCLAIMER.md"
    man1.install "polinrider.1"
  end

  def caveats
    <<~EOS
      Read-only unless you pass --apply. Start with:
        polinrider
      It asks what you want to check and walks you through it.
    EOS
  end

  test do
    output = shell_output("#{bin}/polinrider --version")
    assert_match version.to_s, output
    refute_match "NOT USABLE", output
  end
end
