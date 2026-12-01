class Hpp < Formula
  desc 'CLI tool for searching Japanese restaurants using the HotPepper Gourmet API'
  version '0.2.12'
  homepage 'https://github.com/jackchuka/hpp'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.12/hpp_0.2.12_darwin_arm64.tar.gz'
      sha256 '97ba8df780b225b75cdd67f73135aa08c5eef198473b36080076e1f39e0fb6b2'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.12/hpp_0.2.12_darwin_amd64.tar.gz'
      sha256 'e341a5aca8f22270fb05dd369b5385939fc8a3f6abe9e85db444b1c4b59a70b7'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.12/hpp_0.2.12_linux_arm64.tar.gz'
      sha256 'af57b4926a59cf604db3b3489b08be490dd3a288ee67d64fd52e627448c4b0e5'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.12/hpp_0.2.12_linux_amd64.tar.gz'
      sha256 '1faa351b26cf3fc498a68124bd1b17763eaa7acb79cf2f9f7c203f6f1a22c90e'
    end
  end

  head do
    url 'https://github.com/jackchuka/hpp.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'hpp'
  end
end
