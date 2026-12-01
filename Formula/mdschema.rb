class Mdschema < Formula
  desc 'A declarative schema-based Markdown validator that helps maintain consistent documentation structure across projects.'
  version '0.16.1'
  homepage 'https://github.com/jackchuka/mdschema'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.16.1/mdschema_0.16.1_darwin_arm64.tar.gz'
      sha256 '609c9a7b3d1ef9f153031ffc382c2bed180c9671ec026e0d74640a00bf0799a5'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.16.1/mdschema_0.16.1_darwin_amd64.tar.gz'
      sha256 'd2b7ca54d80a29dd09ad5b571775fa1e619a50287d9d263e868e6f970977bb9f'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.16.1/mdschema_0.16.1_linux_arm64.tar.gz'
      sha256 '6ca601e33c921fc7d76070055a5372b3cd2453d0f7ffe0ea05112be78ac0ac7e'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.16.1/mdschema_0.16.1_linux_amd64.tar.gz'
      sha256 '9abb8db2549b97391af3ab21b522fc4eef1158c8fc1ffc0000a6b07e2a66b9bc'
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
