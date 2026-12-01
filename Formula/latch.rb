class Latch < Formula
  desc 'Task runner with approval gates. Define multi-step command pipelines, gate irreversible actions behind human approval, and optionally schedule them with cron.'
  version '0.6.13'
  homepage 'https://github.com/jackchuka/latch'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/latch/releases/download/v0.6.13/latch_0.6.13_darwin_arm64.tar.gz'
      sha256 'ce95ba719398fa244d277411760a71c7709aba8db19fe06e45b8b298957b35c0'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/latch/releases/download/v0.6.13/latch_0.6.13_darwin_amd64.tar.gz'
      sha256 '82fabe80192e05197c5f47c940fee688249d26a392dd6d45c80155b7f021813e'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/latch/releases/download/v0.6.13/latch_0.6.13_linux_arm64.tar.gz'
      sha256 '6a1429ed1797a6364535a9d44dd119d4e13443230177dfcac2590920e6e1e209'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/latch/releases/download/v0.6.13/latch_0.6.13_linux_amd64.tar.gz'
      sha256 '84b63dca903c9cb35f499ab23b777d61ff04cb4b9f2c46dfbcbb3c3f2ddb2470'
    end
  end

  head do
    url 'https://github.com/jackchuka/latch.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'latch'
  end

  def post_install
    if OS.mac?
      system 'codesign', '-s', '-', '-i', 'com.latch.cli', '-f', bin/'latch'
    end
  end
end
