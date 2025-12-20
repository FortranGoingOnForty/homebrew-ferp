class Ferp < Formula
  desc "A GNU grep clone written in Fortran"
  homepage "https://github.com/FortranGoingOnForty/ferp"
  url "https://github.com/FortranGoingOnForty/ferp/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "bf224a963f43a896d17b0f42c4faf71bee174d7eae6a68cf53262464f3e396e5"
  head "https://github.com/FortranGoingOnForty/ferp.git", branch: "trunk"

  depends_on "gcc" => :build
  depends_on "llvm" => :build
  depends_on "pcre2"

  def install
    system "make", "release", "FC=gfortran"
    bin.install "ferp"

    # Install documentation
    doc.install "README.md" if File.exist?("README.md")
  end

  test do
    assert_match "hello", pipe_output("#{bin}/ferp hello", "hello world")
  end
end
