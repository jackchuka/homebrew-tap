class Goalias < Formula
  desc 'Instantly standardize Go import aliases across your entire codebase with LSP-powered precision.'
  version '1.0.16'
  homepage 'https://github.com/jackchuka/goalias'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/goalias/releases/download/v1.0.16/goalias_1.0.16_darwin_arm64.tar.gz'
      sha256 '9fbc87cca47d1448fa71a00c745b68505bcdc0d1e52bda6e93752ecb7333ece6'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/goalias/releases/download/v1.0.16/goalias_1.0.16_darwin_amd64.tar.gz'
      sha256 'dce846c7e9131501697dd2b232326511c942c6128ffcc1f87022540fa9ceb916'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/goalias/releases/download/v1.0.16/goalias_1.0.16_linux_arm64.tar.gz'
      sha256 'f37c1ca331c396ce4ac466c6e7fd0e481bb60ba42bce7c1aa44f3ef081f28314'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/goalias/releases/download/v1.0.16/goalias_1.0.16_linux_amd64.tar.gz'
      sha256 '4a90e9c91ae63503e36c083683efac791e5bc94656b4334dee9582ad00826379'
    end
  end

  head do
    url 'https://github.com/jackchuka/goalias.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'goalias'
  end
end
