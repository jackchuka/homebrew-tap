class Gv < Formula
  desc 'Git Vision - monitor multiple git repositories'
  version '0.1.17'
  homepage 'https://github.com/jackchuka/gv'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/gv/releases/download/v0.1.17/gv_0.1.17_darwin_arm64.tar.gz'
      sha256 '10b4ec1e343bc4e24ae4231719e22b299e35e815c44288ffad85a3abab36d9a8'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/gv/releases/download/v0.1.17/gv_0.1.17_darwin_amd64.tar.gz'
      sha256 '6813adcaf2ab874dba44bbc789d234c91ae3cab0453fcd3da9ceca9c463e69e4'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/gv/releases/download/v0.1.17/gv_0.1.17_linux_arm64.tar.gz'
      sha256 'e105e3df64825e6a3f3846d5097db10c5035e07becb4400daa14abea84d0392f'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/gv/releases/download/v0.1.17/gv_0.1.17_linux_amd64.tar.gz'
      sha256 'faa709486d0f0b0f72a2180c99b2438457c29c78ae5b5e91281d917bbc359c68'
    end
  end

  head do
    url 'https://github.com/jackchuka/gv.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'gv'
  end
end
