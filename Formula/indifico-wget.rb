class IndificoWget < Formula
  desc "A simple project demonstrating the use of OOP structures, C++ project structure, and header including procedures."
  version "1.0"
  homepage "https://github.com/Indifico/Elais-Gamma-Decoder"
  url "https://github.com/Indifico/Elais-Gamma-Decoder/releases/download/v1.0/egdecoder-v1.0-macos-arm64.tar.gz"
  sha256 "fbaf9df9c3c5fc15634178da0ff5e6b3bde658434d2c76c64bd3eb21c8ea4d04"
  license ""

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    bin.install "build/egdecoder"
  end

  test do
    system "false"
  end
end
