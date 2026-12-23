class Tuna < Formula
  desc "CLI guitar tuner"
  homepage "https://github.com/goodpals/tuna"
  url "https://github.com/goodpals/tuna/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "94de1d879707e61ccd80df6990954d3a7d8b806336a3b95322c260dc72fad820"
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
