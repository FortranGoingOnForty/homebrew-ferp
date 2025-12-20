class Ferp < Formula
  desc "A GNU grep clone written in Fortran"
  homepage "https://github.com/FortranGoingOnForty/ferp"
  url "https://github.com/FortranGoingOnForty/ferp/archive/refs/tags/v0.8.7.tar.gz"
  sha256 "c40e7670c8ac7631c921e47fb304ba383d567046803d40bfe008506f31f0f255"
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
