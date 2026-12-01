class ConfluenceMd < Formula
  desc 'From Confluence to clean Markdown, images and all, in one command'
  version '0.3.28'
  homepage 'https://github.com/jackchuka/confluence-md'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/confluence-md/releases/download/v0.3.28/confluence-md_0.3.28_darwin_arm64.tar.gz'
      sha256 '7399749384f4fa4ff2169cf83f3c4e129102ca5e2f64af6c915d420a9917d972'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/confluence-md/releases/download/v0.3.28/confluence-md_0.3.28_darwin_amd64.tar.gz'
      sha256 '8f8e40b64cd55a5be4cfff2761852a35ca0f3dc03ba2f77f228d52e3c97834a0'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/confluence-md/releases/download/v0.3.28/confluence-md_0.3.28_linux_arm64.tar.gz'
      sha256 '906e77dcec29564da2a73a4fdd09d76fca7628a26bddb1a9d8ae68c9540ebb45'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/confluence-md/releases/download/v0.3.28/confluence-md_0.3.28_linux_amd64.tar.gz'
      sha256 '15472de5b45917d648b9749833e3851ed379ae8cb578bc35ec0de8a30f1fccb9'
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
