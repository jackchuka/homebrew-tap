class Hpp < Formula
  desc 'CLI tool for searching Japanese restaurants using the HotPepper Gourmet API'
  version '0.2.13'
  homepage 'https://github.com/jackchuka/hpp'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.13/hpp_0.2.13_darwin_arm64.tar.gz'
      sha256 '98deec510f6175a76927c8216faa607195d4cb1fb641516fc17086144873ba07'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.13/hpp_0.2.13_darwin_amd64.tar.gz'
      sha256 '2b1058d60f90f8a36c999553d59373366397cb7d26d1be95addfaa3d7e03eaae'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.13/hpp_0.2.13_linux_arm64.tar.gz'
      sha256 'f0da784fe89a47a4a68d0030cd7628fcc9717dfc33f64bd1e8c6a4c5a858af54'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.13/hpp_0.2.13_linux_amd64.tar.gz'
      sha256 '3fafa0ad0c19e91b35aa5a1844dd6f4410aacb3aa500992bd08f431143804523'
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
