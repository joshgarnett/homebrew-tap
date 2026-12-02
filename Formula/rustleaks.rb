# Written by the Rustleaks release workflow. Do not edit.
class Rustleaks < Formula
  desc "Secret scanner for Git repositories, folders, archives and standard input"
  homepage "https://github.com/joshgarnett/rustleaks"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.3.1/rustleaks-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "86059ed13241a4d270e2d5bf9b362024938a0db1a11e5070aef432542811ce1a"
    end

    on_intel do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.3.1/rustleaks-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "e2381db54f13263fe9505f694d94d7a52d5289a0db596961d0a9ef91b03bdc26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.3.1/rustleaks-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f6f14eed2c9bc6a435a8138ce5075c418c7b0b7ad2e88ed184227f8f7877c2f"
    end

    on_intel do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.3.1/rustleaks-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6542fe4182cd58dc67dbdf28b4c47c925af1fa8c4af3ed749bb5945badc1f07"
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
