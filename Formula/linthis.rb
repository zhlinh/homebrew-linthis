class Linthis < Formula
  desc "A fast linter and formatter"
  homepage "https://github.com/zhlinh/linthis"
  version "0.28.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/linthis/releases/download/v#{version}/linthis-aarch64-apple-darwin.tar.gz"
      sha256 "6c856ce3c085b13c3a32f354c2852f17ceed18e342c8a59e6e54b3e6ed17a806" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/linthis/releases/download/v#{version}/linthis-x86_64-apple-darwin.tar.gz"
      sha256 "56909c5a041081e8516a95e31c12f6b7c118dfd42603a14d94ce08f652db0574" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/linthis/releases/download/v#{version}/linthis-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bdd8bd9b4ff64a90dc969f30681c26e708610c8a2aedc50761618d8ddc2a4fc2" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/linthis/releases/download/v#{version}/linthis-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2f0c02f1e0f6ae1fc3eb112762a9c1fc7c467e01c2d35b7066cfb35d7dd269c" # linux-x86_64
    end
  end

  def install
    bin.install "linthis"
  end
end
