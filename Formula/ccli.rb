class Ccli < Formula
  desc 'A unified CLI for inspecting your Claude Code installation — MCP servers, skills, rules, projects, and metadata.'
  version '0.5.5'
  homepage 'https://github.com/jackchuka/ccli'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/ccli/releases/download/v0.5.5/ccli_0.5.5_darwin_arm64.tar.gz'
      sha256 'ef496ec2266ee95375701fc4984fa8dd75480d90f15c0e10524f967c74b35d72'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/ccli/releases/download/v0.5.5/ccli_0.5.5_darwin_amd64.tar.gz'
      sha256 '290594b832ee95049baa890015b37d26c4e8bbe76748d0a3d64d288d23f51900'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/ccli/releases/download/v0.5.5/ccli_0.5.5_linux_arm64.tar.gz'
      sha256 'd8165745b23886f43bab0948cafa25a62bdfada503ef3a0c8fe951a0cf560681'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/ccli/releases/download/v0.5.5/ccli_0.5.5_linux_amd64.tar.gz'
      sha256 '714463f07815bef0ce9072fd4cabce67d1565a5480c6717fe962bbcc595292f6'
    end
  end

  head do
    url 'https://github.com/jackchuka/ccli.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'ccli'
  end
end
