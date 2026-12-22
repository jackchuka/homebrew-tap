class Slackcli < Formula
  desc 'The Slack CLI and MCP server built for LLM-powered agents and programmatic access.'
  version '0.3.34'
  homepage 'https://github.com/jackchuka/slackcli'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.34/slackcli_0.3.34_darwin_arm64.tar.gz'
      sha256 '0150301697a715f1b1653e7d38a5db49ccbe30f38bcaf8c48d7b203b17647da8'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.34/slackcli_0.3.34_darwin_amd64.tar.gz'
      sha256 '6d853182011269e3ac340b045b9617ef8c67e3ac2cab5c952050e1d35f97231c'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.34/slackcli_0.3.34_linux_arm64.tar.gz'
      sha256 '6f5ffb327dcb45c88587aa835afd25864ce3569c4cd6320f36134760d93e9beb'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.34/slackcli_0.3.34_linux_amd64.tar.gz'
      sha256 '814329c8482759aa70c06b2ec5da0a17bc62506778d3d87fd43203a2381fef23'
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
