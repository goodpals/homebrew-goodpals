class Simcleaner < Formula
  desc "CLI tool for cleaning ios simulator devices & runtimes"
  homepage "https://github.com/goodpals/simcleaner"
  url "https://github.com/goodpals/simcleaner/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c401bc722cd1e4616d9f2b9a5810940e5cede1ed23bcc54c6e0c18297c18c4d2"
  license "AGPL-3.0"
  head "https://github.com/goodpals/simcleaner.git", branch: "main"

  bottle do
    root_url "https://github.com/goodpals/homebrew-goodpals/releases/download/simcleaner-1.0.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "382c3eba4baf5de27e69dd6fcfb695f864dc91bfee9533f9060e9a6de0a7e6fd"
  end

  depends_on "rust" => :build
  depends_on :macos # obv only works with mac since it needs xcode

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "simcleaner #{version}", shell_output("#{bin}/simcleaner --version").strip
  end
end
