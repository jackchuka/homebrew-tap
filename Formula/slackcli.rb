class Slackcli < Formula
  desc 'The Slack CLI and MCP server built for LLM-powered agents and programmatic access.'
  version '0.3.33'
  homepage 'https://github.com/jackchuka/slackcli'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.33/slackcli_0.3.33_darwin_arm64.tar.gz'
      sha256 'dffb8177aa9195c5da15202c3b7d061b110284abe50a634cdbbca7b663597a15'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.33/slackcli_0.3.33_darwin_amd64.tar.gz'
      sha256 '2a5cbb2436ec17c83ea53d25fe5746ce18fdc5ef9bce7a89fa72afe1ff164a51'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.33/slackcli_0.3.33_linux_arm64.tar.gz'
      sha256 '0e224c7ef8b0a0a6f0790bb20559ea876f172951ed7fe18ae3a957db596a848f'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.33/slackcli_0.3.33_linux_amd64.tar.gz'
      sha256 'fd10b6ac2fdd7b44b2a81e8b48ef91bcd1fe5f52c35ba0b1a83c0896354f8a93'
    end
  end

  head do
    url 'https://github.com/jackchuka/slackcli.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'slackcli'
  end
end
