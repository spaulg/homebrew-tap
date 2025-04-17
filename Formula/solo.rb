class Solo < Formula
  desc "Solo development environment"
  homepage "https://github.com/cardio-sh/solo"
  license :cannot_represent
  
  #url "https://github.com/cardio-sh/solo/archive/refs/tags/v0.1.tar.gz"
  #sha256 "xyz"
  head "https://github.com/cardio-sh/solo.git", :branch => "master"

  depends_on "go" => :build
  depends_on "protobuf" => :build
  depends_on "protoc-gen-go" => :build
  depends_on "protoc-gen-go-grpc" => :build
  
  def install
    system "make"
    system "make", "install"
  end

  test do
    # make test
    system "make", "test" 
  end
end
