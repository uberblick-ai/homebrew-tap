class Uberblick < Formula
  desc "Local-first collaborative documents for people and agents"
  homepage "https://github.com/uberblick-ai/uberblick-2"
  url "https://github.com/uberblick-ai/homebrew-tap/releases/download/v0.4.20/uberblick-0.4.20.tar.gz"
  version "0.4.20"
  sha256 "06bea7615a9b48c6a0bfe0a0f0ce0060699285ffad1ec5a3bf366117b0ecb1f3"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    inreplace libexec/"bin/ub", "#!/usr/bin/env node", "#!#{formula_opt_bin("node")}/node"
    bin.install_symlink libexec/"bin/ub"
    bin.install_symlink libexec/"bin/uberblick"
  end

  def caveats
    <<~EOS
      Uberblick keeps workspaces in ~/.local/share/uberblick and logins in ~/.config/uberblick.
      brew uninstall leaves them in place; run ub uninstall to remove Uberblick and choose whether to delete them.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/ub --version").strip
    assert_equal version.to_s, shell_output("#{bin}/uberblick --version").strip
  end
end
