class Postura < Formula
  desc 'A deterministic CLI that audits your GitHub enterprise, orgs, and repos against a security baseline you own — rules are data, the bar is per-target.'
  version '0.4.4'
  homepage 'https://github.com/jackchuka/postura'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/postura/releases/download/v0.4.4/postura_0.4.4_darwin_arm64.tar.gz'
      sha256 'e6ef256e634cc67b22bc5317e51070c2142084fa3edc26a04e196458980b6c45'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/postura/releases/download/v0.4.4/postura_0.4.4_darwin_amd64.tar.gz'
      sha256 '8005f99aba2e0dd159ff0a1779fe71687e02c88c26731f5b50998bb13751f90c'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/postura/releases/download/v0.4.4/postura_0.4.4_linux_arm64.tar.gz'
      sha256 'e17168cf0ec4650b56f8834e7afeb7e5b50b34b8be2066598f0e4eafbda79c46'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/postura/releases/download/v0.4.4/postura_0.4.4_linux_amd64.tar.gz'
      sha256 '48381f51b1bf53971e60245ba5a0a84289a89169011c3c6e2d8b10d39ba5b82d'
    end
  end

  head do
    url 'https://github.com/jackchuka/postura.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'go', 'build', '-o', 'postura', '.'
    end
    bin.install 'postura'
  end

  test do
    system "#{bin}/postura", '-h'
  end
end
