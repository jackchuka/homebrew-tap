class ConfluenceMd < Formula
  desc 'From Confluence to clean Markdown, images and all, in one command'
  version '0.3.29'
  homepage 'https://github.com/jackchuka/confluence-md'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/confluence-md/releases/download/v0.3.29/confluence-md_0.3.29_darwin_arm64.tar.gz'
      sha256 '0bb4bc7335e7518e9edec34375bfc91d6999e6f8fa726c57b3f85c1f9c97bfe8'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/confluence-md/releases/download/v0.3.29/confluence-md_0.3.29_darwin_amd64.tar.gz'
      sha256 '61f3eaf032f14a2e9f30ee0176703423b8f1659cecb8b480267700f95d5e1b05'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/confluence-md/releases/download/v0.3.29/confluence-md_0.3.29_linux_arm64.tar.gz'
      sha256 'ee8211dfe3fb6a0468ea38a9e025e288b5aeab56a936b1fc842df55e06d59741'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/confluence-md/releases/download/v0.3.29/confluence-md_0.3.29_linux_amd64.tar.gz'
      sha256 '1c2f08b0789c7623d2a94ea9ccd2a4b9bdcff3763f82aebc35c91b19467290ff'
    end
  end

  head do
    url 'https://github.com/jackchuka/confluence-md.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'confluence-md'
  end
end
