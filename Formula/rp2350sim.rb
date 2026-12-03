# typed: false
# frozen_string_literal: true

class Rp2350sim < Formula
  desc "RP2350 emulator with a desktop UI"
  homepage "https://github.com/akhenakh/rp2350sim"
  # Apple Silicon is the default; on_intel overrides it.
  url "https://github.com/akhenakh/rp2350sim/releases/download/v0.7.0/rp2350sim_0.7.0_darwin_arm64.tar.gz"
  sha256 "6229e3e29872257bba61f725dc4cb001a2c8e00474616370bec7270306cf706d"
  license "Apache-2.0"

  # Homebrew on Linux is not supported; Linux users install the release
  # tarball directly.
  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/akhenakh/rp2350sim/releases/download/v0.7.0/rp2350sim_0.7.0_darwin_amd64.tar.gz"
      sha256 "6fc7ae73ce8667b5e2d3374daed8b10eefa365075a7f446141153895b0d4ad85"
    end
  end

  def install
    bin.install "rp2350sim"
    bin.install "rp2350sim-ui"
  end

  test do
    assert_match "rp2350sim", shell_output("#{bin}/rp2350sim -version")
    assert_match "rp2350sim-ui", shell_output("#{bin}/rp2350sim-ui --version")
  end
end
