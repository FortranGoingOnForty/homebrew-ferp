class Ferp < Formula
  desc "A GNU grep clone written in Fortran"
  homepage "https://github.com/FortranGoingOnForty/ferp"
  url "https://github.com/FortranGoingOnForty/ferp/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "9c0da19c94b5141cebb7bb57226999eccd2cb6f5847dde5b6f64450f5a9cd146"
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
