class Linthis < Formula
  desc "A fast linter and formatter"
  homepage "https://github.com/zhlinh/linthis"
  version "0.28.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/linthis/releases/download/v#{version}/linthis-aarch64-apple-darwin.tar.gz"
      sha256 "3f875f6dacc1b3259ede0a3fdd7ea952998c761e1a0b182a1d28ef989f2e3514" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/linthis/releases/download/v#{version}/linthis-x86_64-apple-darwin.tar.gz"
      sha256 "08e9995aa20fa4827f1c1eb362d5995ec4fc2cfdeb6fd6643dc19c18834c0813" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/linthis/releases/download/v#{version}/linthis-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "437a1aeee0c6a6b2116e2f5bc966b70ba03d991587a5402bcf67414978307454" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/linthis/releases/download/v#{version}/linthis-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f5ab054650804f0cee80f018e0af62754c54d924547e2c842a2845a6bedb0788" # linux-x86_64
    end
  end

  def install
    bin.install "linthis"
  end
end
