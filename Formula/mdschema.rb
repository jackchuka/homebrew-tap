class Mdschema < Formula
  desc 'A declarative schema-based Markdown validator that helps maintain consistent documentation structure across projects.'
  version '0.17.0'
  homepage 'https://github.com/jackchuka/mdschema'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.0/mdschema_0.17.0_darwin_arm64.tar.gz'
      sha256 'dda17f00f0701e33b5742fdb36ac61a2c844234b6025a6e2a9f7d88b13d392e2'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.0/mdschema_0.17.0_darwin_amd64.tar.gz'
      sha256 'ebca3285013788b1bebe9ccf6d909d9a0fe44f104e7109cb2855a33210e932b3'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.0/mdschema_0.17.0_linux_arm64.tar.gz'
      sha256 'cccb05bb0cec1febd18a5d88ca8c6d6c04c7c97dd1c8cf7298899aa9e27a0cc2'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.0/mdschema_0.17.0_linux_amd64.tar.gz'
      sha256 'f9eb4361b7357fab7ebf8e53be0456f9f84882300cdf20477afce38d2e70a9f0'
    end
  end

  head do
    url 'https://github.com/jackchuka/mdschema.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'mdschema'
  end
end
