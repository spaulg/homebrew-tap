class Solo < Formula
  desc "Solo development environment"
  homepage "https://github.com/spaulg/solo"
  license "Apache-2.0"
  
  url "https://github.com/spaulg/solo/archive/refs/tags/v0.4.tar.gz"
  sha256 "2e4c0817ca1ab6354b69e643dbdc251de76bbe4ad5b17cd875818678074aa8c1"

  depends_on "go" => :build
  depends_on "protobuf" => :build
  depends_on "protoc-gen-go" => :build
  depends_on "protoc-gen-go-grpc" => :build
  
  def install
    system "make", "build"
    system "make", "PREFIX=#{prefix}", "install"
  end

  test do
    system "make", "test" 
  end
end
