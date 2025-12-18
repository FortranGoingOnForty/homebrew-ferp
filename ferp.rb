class Ferp < Formula
  desc "A GNU grep clone written in Fortran"
  homepage "https://github.com/FortranGoingOnForty/ferp"
  url "https://github.com/FortranGoingOnForty/ferp/archive/refs/tags/v0.8.6.tar.gz"
  sha256 "3febe342413219b7100ef82c5b75b9a88316dcd7aef738d02143639405ef23fe"
  head "https://github.com/FortranGoingOnForty/ferp.git", branch: "trunk"

  depends_on "gcc" => :build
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
