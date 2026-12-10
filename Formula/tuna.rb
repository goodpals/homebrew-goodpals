class Tuna < Formula
  desc "CLI guitar tuner"
  homepage "https://github.com/goodpals/tuna"
  url "https://github.com/goodpals/tuna/archive/refs/tags/v0.1.0.tar.gz"
  version "0.1.0"
  sha256 "1e5d22f66fd8b5074398a8e5dfd33127e5e8bbf4cb0b379f367e57f8ca6f00db"
  license "GPL-3.0-or-later"
  head "https://github.com/goodpals/tuna.git", branch: "main"

  depends_on "dart-sdk" => :build

  on_linux do
    depends_on "alsa-lib"
  end

  def install
    system "dart", "pub", "get"
    system "dart", "build", "cli", "-t", "bin/tuna.dart", "-o", "build_out"
    libexec.install Dir["build_out/bundle/*"]
    bin.install_symlink libexec/"bin/tuna"
  end

  test do
    assert_match "tuna #{version}", shell_output("#{bin}/tuna --version").strip
    refute_empty (libexec/"lib").glob("libhum_cpal_*")
  end
end
