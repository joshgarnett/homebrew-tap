# Written by the Rustleaks release workflow. Do not edit.
class Rustleaks < Formula
  desc "Secret scanner for Git repositories, folders, archives and standard input"
  homepage "https://github.com/joshgarnett/rustleaks"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.4.0/rustleaks-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "041c0ff132579d43ddd315376b8f15f7241333decc498301c7d496def66d60ca"
    end

    on_intel do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.4.0/rustleaks-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "16dfc60a20346c3c58b9612938137f81e654effae58c71ce5e32fb43a4f91769"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.4.0/rustleaks-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6ccf1aaeacc4f13e5b58ef4536fe29556bf3881c512a442fa18456b34213d4db"
    end

    on_intel do
      url "https://github.com/joshgarnett/rustleaks/releases/download/v0.4.0/rustleaks-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "447199bbe97ac169af040744cd8dd2722c21f4e4c62c4859f226d39fd5054f36"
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
