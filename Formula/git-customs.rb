class GitCustoms < Formula
  desc 'Client-side, cross-host pre-push gate that catches PII and secrets — using an engine you choose — before anything reaches a public remote.'
  version '0.1.8'
  homepage 'https://github.com/jackchuka/git-customs'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/git-customs/releases/download/v0.1.8/git-customs_0.1.8_darwin_arm64.tar.gz'
      sha256 '813de0956b09cacf29907500eaa38e12eda71d1e6e7e3e13e6b1a11e4de01ba7'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/git-customs/releases/download/v0.1.8/git-customs_0.1.8_darwin_amd64.tar.gz'
      sha256 '031e0e017991de836da5a24718882106af8f06571174860e1ae76f3848fa97aa'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/jackchuka/git-customs/releases/download/v0.1.8/git-customs_0.1.8_linux_arm64.tar.gz'
      sha256 '1b7732eb4d610ede82430c38699f1b6715aced0958aaf5838094cb4bcb4bb2e0'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/git-customs/releases/download/v0.1.8/git-customs_0.1.8_linux_amd64.tar.gz'
      sha256 '1a9633309d6ebeb99cf482fadb3157c96c4c082cfc86db8470cd0c62ec28d14f'
    end
  end

  head do
    url 'https://github.com/jackchuka/git-customs.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'go', 'build', '-o', 'git-customs', '.'
    end
    bin.install 'git-customs'
  end
end
