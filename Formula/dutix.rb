class Dutix < Formula
  desc 'Set default apps, migrate file associations, and manage handlers on macOS'
  version '0.5.3'
  homepage 'https://github.com/jackchuka/dutix'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/jackchuka/dutix/releases/download/v0.5.3/dutix_0.5.3_darwin_arm64.tar.gz'
      sha256 '04ef41748e459383bc5574482fc8808f872295c49e0e2c25eb3c15d4b4fadf3f'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/jackchuka/dutix/releases/download/v0.5.3/dutix_0.5.3_darwin_amd64.tar.gz'
      sha256 'e9b652d63d82a389093cba580d0456b296a27590a76e8830dffa31d72df896a9'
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
