class Solo < Formula
  desc "Solo development environment"
  homepage "https://github.com/spaulg/solo"
  license "Apache-2.0"
  
  url "https://github.com/spaulg/solo.git", tag: "v0.5", revision: "4ef290af345ecf9ba8ea9d78b2040befcdb8b2d2"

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
