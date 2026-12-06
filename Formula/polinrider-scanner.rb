class PolinriderScanner < Formula
  desc "Detect and clean up after the PolinRider supply-chain campaign"
  homepage "https://github.com/meSingh/polinrider-scanner"
  version "3.3.3"
  license "MIT"

  # One prebuilt binary per platform, from the signed release. Each archive
  # carries the binary with its indicator set (ioc/) beside it.
  on_macos do
    on_arm do
      url "https://github.com/meSingh/polinrider-scanner/releases/download/v3.3.3/polinrider-v3.3.3-macos-arm64.tar.gz"
      sha256 "8dce089f8c824c5985fc3b445e71db0ffc352ad929ed2176803c269eb810a23b"
    end
    on_intel do
      url "https://github.com/meSingh/polinrider-scanner/releases/download/v3.3.3/polinrider-v3.3.3-macos-x86_64.tar.gz"
      sha256 "3807fbf0793bc42a0e4e708569abbf94916db0c17e96aeabefbcbe304884ab4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meSingh/polinrider-scanner/releases/download/v3.3.3/polinrider-v3.3.3-linux-arm64.tar.gz"
      sha256 "f1dd315c6f3117d8794bdbe0c28ab78167fc45ee6e629998cf7b77946a29cf33"
    end
    on_intel do
      url "https://github.com/meSingh/polinrider-scanner/releases/download/v3.3.3/polinrider-v3.3.3-linux-x86_64.tar.gz"
      sha256 "0b794c9b4fb44473494b4fc92b719ac9a719d9b92c553f9065dbe91680d3f42a"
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
