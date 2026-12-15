class Mdschema < Formula
  desc 'A declarative schema-based Markdown validator that helps maintain consistent documentation structure across projects.'
  version '0.17.1'
  homepage 'https://github.com/jackchuka/mdschema'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.1/mdschema_0.17.1_darwin_arm64.tar.gz'
      sha256 '02bb47c8987c8c67d69d333cd376884eecdadc35a6a615c623cdc2dfcfd47510'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.1/mdschema_0.17.1_darwin_amd64.tar.gz'
      sha256 '674c0371c39794b9c17cabca7dab02234d75ead4c7a0d61aa733b40e27eb6ede'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.1/mdschema_0.17.1_linux_arm64.tar.gz'
      sha256 'b649cd8076884b457e6d55cdf856ed25aadaa6fc3050ad67670b125b3276947d'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/mdschema/releases/download/v0.17.1/mdschema_0.17.1_linux_amd64.tar.gz'
      sha256 'df6942e05e9181b1c06155d81bb7206a09444e9505e23730bf437d3c833bb230'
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
