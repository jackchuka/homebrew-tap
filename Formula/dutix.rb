class Dutix < Formula
  desc 'Set default apps, migrate file associations, and manage handlers on macOS'
  version '0.5.2'
  homepage 'https://github.com/jackchuka/dutix'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/dutix/releases/download/v0.5.2/dutix_0.5.2_darwin_arm64.tar.gz'
      sha256 'c753dd07630ecc39791cdab5e630b3304199f43a095819962d969613b3278790'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/dutix/releases/download/v0.5.2/dutix_0.5.2_darwin_amd64.tar.gz'
      sha256 '151af490906242a4df0b4d69207183a25ceb88609c876c51c2667023625a6b42'
    end
  end

  head do
    url 'https://github.com/jackchuka/dutix.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'dutix'
  end
end
