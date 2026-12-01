class Edinet < Formula
  desc 'A single-binary CLI for EDINET — search, download, and extract Japanese corporate filings from the FSA disclosure system'
  version '0.2.5'
  homepage 'https://github.com/jackchuka/edinet-cli'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/edinet-cli/releases/download/v0.2.5/edinet_0.2.5_darwin_arm64.tar.gz'
      sha256 '4207b9f7356ddc470e515abdd77d760f3d45c9f9a2b39639cdd512ad65d4dbcd'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/edinet-cli/releases/download/v0.2.5/edinet_0.2.5_darwin_amd64.tar.gz'
      sha256 '8d1c80ad946a3b3378e0c61b4ce05598f576f8dd80679efc1c5cfbab2f2328fd'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/edinet-cli/releases/download/v0.2.5/edinet_0.2.5_linux_arm64.tar.gz'
      sha256 'ff3852486e136ec36308a3188927a9d5246dbbfa0aab8a2ca8f71665ceba0fce'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/edinet-cli/releases/download/v0.2.5/edinet_0.2.5_linux_amd64.tar.gz'
      sha256 '33087326ddefd592a087b2633ba226de47aca57c93c6061204c493cb254464d7'
    end
  end

  head do
    url 'https://github.com/jackchuka/edinet-cli.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'go', 'build', '-o', 'edinet', './cmd/edinet'
    end
    bin.install 'edinet'
  end
end
