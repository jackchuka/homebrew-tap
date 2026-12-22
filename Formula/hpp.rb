class Hpp < Formula
  desc 'CLI tool for searching Japanese restaurants using the HotPepper Gourmet API'
  version '0.2.14'
  homepage 'https://github.com/jackchuka/hpp'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.14/hpp_0.2.14_darwin_arm64.tar.gz'
      sha256 '37c21a9b7be30a07fbb76359d0c8126a2e8b6dd0b3c3f1198734609e934cda23'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.14/hpp_0.2.14_darwin_amd64.tar.gz'
      sha256 '048b37e7e496bc366a1d71d16351f9ae4c00bcaff4aebc280bcc5e207ed7bd6f'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.14/hpp_0.2.14_linux_arm64.tar.gz'
      sha256 'a7566a3c6a0a54c3a43a6b9b02794516fa164b76c0e8829bda9db27fabc6823d'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/hpp/releases/download/v0.2.14/hpp_0.2.14_linux_amd64.tar.gz'
      sha256 'a4e3ed3d640ca7b36fae7035f6f74eacf7ee67f1b6f94b0a6ab93822c274826c'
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
