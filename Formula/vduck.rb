# typed: false
# frozen_string_literal: true

class Vduck < Formula
  desc "Simple terminal UI for DuckDB"
  homepage "https://github.com/akhenakh/vduck"
  # Apple Silicon is the default; on_intel overrides it.
  url "https://github.com/akhenakh/vduck/releases/download/v1.2.6/vduck_Darwin_arm64.tar.gz"
  sha256 "d015bfc9646496d50800790e56665ae89b3d6be7f52b776e22347e9c5e20d4ed"
  license "MIT"

  # Homebrew on Linux is not supported; Linux users install the release
  # tarball directly.
  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/akhenakh/vduck/releases/download/v1.2.6/vduck_Darwin_x86_64.tar.gz"
      sha256 "c07bdf43e3c1794a2c3d458ae46a5afa3d9cf298a83916c59ed7957010d19e6b"
    end
  end

  def install
    bin.install "vduck"
  end

  test do
    assert_match "flag provided but not defined", shell_output("#{bin}/vduck -bogus 2>&1", 2)
  end
end
