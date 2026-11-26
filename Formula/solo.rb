class Solo < Formula
  desc "Solo development environment"
  homepage "https://github.com/spaulg/solo"
  license "Apache-2.0"
  
  url "https://github.com/spaulg/solo.git", tag: "v0.6", revision: "a8eb33ae39c0cc31043ae614a8c4036209f16a4f"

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
