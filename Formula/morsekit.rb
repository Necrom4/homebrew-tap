class Morsekit < Formula
  desc "Terminal Morse code keyer with live translation"
  homepage "https://github.com/Necrom4/morsekit"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Necrom4/morsekit/releases/download/v0.1.1/morsekit_Darwin_arm64.tar.gz"
      sha256 "d362e69fa53e0ea1b7af359c3f716fae39e3fee8b924c12a0070bfbfd60f8bf2"
    else
      url "https://github.com/Necrom4/morsekit/releases/download/v0.1.1/morsekit_Darwin_x86_64.tar.gz"
      sha256 "f6881e9c0f00e53a2a57bfaeded9eefdb58753cf0223614e2c2655e3fb3c82c8"
    end
  end

  on_linux do
    depends_on "alsa-lib"
    depends_on "patchelf" => :build

    if Hardware::CPU.arm?
      url "https://github.com/Necrom4/morsekit/releases/download/v0.1.1/morsekit_Linux_arm64.tar.gz"
      sha256 "637d63e555587dc74a52cf2479835d35debcda2c514202925fe1153c6d3abb87"
    else
      url "https://github.com/Necrom4/morsekit/releases/download/v0.1.1/morsekit_Linux_x86_64.tar.gz"
      sha256 "e71a56330bb412aaeb26db2460c50f6d78b7ba49a1438b34fbeb6830a121d7cc"
    end
  end

  def install
    bin.install "morsekit"
    if OS.linux?
      system "patchelf", "--add-rpath", Formula["alsa-lib"].opt_lib, bin/"morsekit"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/morsekit --version")
  end
end
