class Tfpacker < Formula
  desc 'Organize Terraform resource, module, data, and variable blocks into clean, rule-based .tf files. Group by type, name prefix, or both, with optional YAML config.'
  version '0.2.16'
  homepage 'https://github.com/jackchuka/tfpacker'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/tfpacker/releases/download/v0.2.16/tfpacker_0.2.16_darwin_arm64.tar.gz'
      sha256 '8f3ae6c9279fc1b56e660ba01523b4cd4a6d5241e82ef9554e98622844099cf8'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/tfpacker/releases/download/v0.2.16/tfpacker_0.2.16_darwin_amd64.tar.gz'
      sha256 '061afa3484f6ff39afce5e5db718dccb54a8d0735aa33d9a5c63bde6c519cb69'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/tfpacker/releases/download/v0.2.16/tfpacker_0.2.16_linux_arm64.tar.gz'
      sha256 'ef143bc0ab7b64635814b6de582736a412e39fd9332cee5a32981e1fbab6722a'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/tfpacker/releases/download/v0.2.16/tfpacker_0.2.16_linux_amd64.tar.gz'
      sha256 '0a80292589dee8bf49053bed5c4d6a1d562ae1778902b8c6346fca578f1285e3'
    end
  end

  head do
    url 'https://github.com/jackchuka/tfpacker.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'tfpacker'
  end
end
