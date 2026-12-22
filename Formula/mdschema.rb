class Mdschema < Formula
  desc 'A declarative schema-based Markdown validator that helps maintain consistent documentation structure across projects.'
  version '0.17.2'
  homepage 'https://github.com/jackchuka/mdschema'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.2/mdschema_0.17.2_darwin_arm64.tar.gz'
      sha256 '5e6a50575dee26e657f46b46bc084d914b078e7ea17db6ff502c6b1cb54de15e'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.2/mdschema_0.17.2_darwin_amd64.tar.gz'
      sha256 'efa772480f1c98894c3d3cd8f21780367298b1d18a14177f4fb49d95dec14454'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.2/mdschema_0.17.2_linux_arm64.tar.gz'
      sha256 '4db4f10221ec7897a75bbdd852193a1e8fc1e02a20cf3073c059477c7d3357ba'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.2/mdschema_0.17.2_linux_amd64.tar.gz'
      sha256 'cd0db6d4be572630c516194fa08c5c8d2f18cf61ec8385e85db5a6917006c866'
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
