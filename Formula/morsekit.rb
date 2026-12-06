class Morsekit < Formula
  desc "Terminal Morse code keyer with live translation"
  homepage "https://github.com/Necrom4/morsekit"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Necrom4/morsekit/releases/download/v0.1.0/morsekit_Darwin_arm64.tar.gz"
      sha256 "29fa8023e859c5454efb47850d61341343f46db1742f2e8473265031aaa8fdd1"
    else
      url "https://github.com/Necrom4/morsekit/releases/download/v0.1.0/morsekit_Darwin_x86_64.tar.gz"
      sha256 "8b28728ab5759e72ac5ef60fc5e41f8d57a4dd64b683620096c319d13e06a294"
    end
  end

  on_linux do
    depends_on "alsa-lib"
    depends_on "patchelf" => :build

    if Hardware::CPU.arm?
      url "https://github.com/Necrom4/morsekit/releases/download/v0.1.0/morsekit_Linux_arm64.tar.gz"
      sha256 "71a769b3bbd0cb1f13088b741c3f83ea461239356c36ff492584efabdbe7e7c8"
    else
      url "https://github.com/Necrom4/morsekit/releases/download/v0.1.0/morsekit_Linux_x86_64.tar.gz"
      sha256 "f9bcb34cc7fd481dddcd6649db60470459b4994fc695fe3d0132a04e7d458fd4"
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
