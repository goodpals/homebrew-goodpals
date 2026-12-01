class Yot < Formula
  desc "Ye Olde Todos: tool for finding todo comments in code and sorting them by age"
  homepage "https://github.com/goodpals/ye_olde_todos"
  url "https://github.com/goodpals/ye_olde_todos/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "cd7acedde7dc986e167b12075059f834a26b5102bc59f247ef7e92bee717271d"
  license "AGPL-3.0"
  head "https://github.com/goodpals/ye_olde_todos.git", branch: "main"
  version "1.4.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    system "cargo", "test"
  end
end
