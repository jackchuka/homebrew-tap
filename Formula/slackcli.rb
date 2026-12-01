class Slackcli < Formula
  desc 'The Slack CLI and MCP server built for LLM-powered agents and programmatic access.'
  version '0.3.32'
  homepage 'https://github.com/jackchuka/slackcli'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.32/slackcli_0.3.32_darwin_arm64.tar.gz'
      sha256 'ba9f3589982ec6662c20859c5b026df0f425b694364b239f1ab0cc865413c317'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.32/slackcli_0.3.32_darwin_amd64.tar.gz'
      sha256 'ccbcfc5af360648ba067cbcedfbf2e2fdc072b0460646f1310cce54d852f23d8'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.32/slackcli_0.3.32_linux_arm64.tar.gz'
      sha256 '06fc678fa493d76445366d6dd82c22337e5e7a4131050ed43815bd1746861269'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/slackcli/releases/download/v0.3.32/slackcli_0.3.32_linux_amd64.tar.gz'
      sha256 'c1a42b563086a29ed847b4d01d32d28b5cd1f63b2aebca1d88fb2f7376d7af68'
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
