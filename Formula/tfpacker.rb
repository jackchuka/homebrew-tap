class Tfpacker < Formula
  desc 'Organize Terraform resource, module, data, and variable blocks into clean, rule-based .tf files. Group by type, name prefix, or both, with optional YAML config.'
  version '0.2.17'
  homepage 'https://github.com/jackchuka/tfpacker'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/tfpacker/releases/download/v0.2.17/tfpacker_0.2.17_darwin_arm64.tar.gz'
      sha256 '0b69db223b3863c4015be596de5f754e27e9efc387b0803f840b83d38eb851be'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/tfpacker/releases/download/v0.2.17/tfpacker_0.2.17_darwin_amd64.tar.gz'
      sha256 '16bf50e2217f5bcda0c47a8e1926cb7aedc3424805b7d693651854ceefbfa59f'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/tfpacker/releases/download/v0.2.17/tfpacker_0.2.17_linux_arm64.tar.gz'
      sha256 'f5aa990655f80c5e09ad4e5385498885ca00557d2157fe8cae1a58bb95a37901'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/tfpacker/releases/download/v0.2.17/tfpacker_0.2.17_linux_amd64.tar.gz'
      sha256 'cccb1c59b1683aadb690128c4c4e935dd9c0e9b8e7461229bbbe0969723b997a'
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
