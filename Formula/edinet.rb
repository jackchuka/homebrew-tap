class Edinet < Formula
  desc 'A single-binary CLI for EDINET — search, download, and extract Japanese corporate filings from the FSA disclosure system'
  version '0.2.6'
  homepage 'https://github.com/jackchuka/edinet-cli'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/edinet-cli/releases/download/v0.2.6/edinet_0.2.6_darwin_arm64.tar.gz'
      sha256 'ff83b28888fd112a41166db21fd382eabde13fe227df950b10aea7bf941d1334'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/edinet-cli/releases/download/v0.2.6/edinet_0.2.6_darwin_amd64.tar.gz'
      sha256 'd0a391371a6ea79a2c5bd4991bedb85cfa4a8695229f65f11b2f81252ef83631'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/edinet-cli/releases/download/v0.2.6/edinet_0.2.6_linux_arm64.tar.gz'
      sha256 'e314ed29b53d2048076b69b41dbe864e2a56b879a2e83aa35dd4bd60c022780c'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/edinet-cli/releases/download/v0.2.6/edinet_0.2.6_linux_amd64.tar.gz'
      sha256 'ed8d461c49d649a375c7d0eccc7e8c408e4bc33cc8f0aa47e4e0a92214526d92'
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
