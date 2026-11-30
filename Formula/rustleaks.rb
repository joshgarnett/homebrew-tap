# Written by the Rustleaks release workflow. Do not edit.
class Rustleaks < Formula
  desc "Secret scanner for Git repositories, folders, archives and standard input"
  homepage "https://github.com/joshgarnett/rustleaks"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.3.0/rustleaks-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "7ffce6e94a533255ef8da442b270234310d7e4445fb4d12568e2c39391127325"
    end

    on_intel do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.3.0/rustleaks-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "2b7b655e740ec3e3213c8eb817cfbbe03e606f6a50e48ebe3ecd7eb5322fc8b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.3.0/rustleaks-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ae90b2cc95a6105bc1150372b2f4adde98bd1a4dc5c10ad0fa6a421c60cab23"
    end

    on_intel do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.3.0/rustleaks-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "320f6e0ad4e80b05130fdc703c78bb45feabfac36dc8d39478347f70bcef89b1"
    end
  end

  def install
    bin.install "rustleaks"
    doc.install "licenses"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustleaks --version")
  end
end
