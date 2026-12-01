class Dutix < Formula
  desc 'Set default apps, migrate file associations, and manage handlers on macOS'
  version '0.5.1'
  homepage 'https://github.com/jackchuka/dutix'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/dutix/releases/download/v0.5.1/dutix_0.5.1_darwin_arm64.tar.gz'
      sha256 '38b20fb09c8ce224154e3dd968e59b675d682eb0bdc206bb1cc681dae85555c7'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/dutix/releases/download/v0.5.1/dutix_0.5.1_darwin_amd64.tar.gz'
      sha256 'e3a55a6169cb1640732ebef60380c9256928700c60ad76da40394db185e74372'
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
