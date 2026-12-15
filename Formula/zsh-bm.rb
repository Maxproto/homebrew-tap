class ZshBm < Formula
  desc "Bookmarks for zsh: jump to directories and drop files into a command"
  homepage "https://github.com/Maxproto/zsh-bm"
  url "https://github.com/Maxproto/zsh-bm/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "e8b06a487359c3712e9377cd8c08c61b43d4027ba1463500271d80576af9c1e4"
  license "GPL-3.0-only"

  depends_on "fzf"

  uses_from_macos "zsh" => :test

  def install
    pkgshare.install "zsh-bm.plugin.zsh"
  end

  def caveats
    <<~EOS
      To activate zsh-bm, add this line to your ~/.zshrc, then open a new shell:

        source #{HOMEBREW_PREFIX}/share/zsh-bm/zsh-bm.plugin.zsh
    EOS
  end

  test do
    bm = "source #{pkgshare}/zsh-bm.plugin.zsh && bm"
    system "zsh", "-c", "#{bm} add ."
    assert_match testpath.basename.to_s, shell_output("zsh -c '#{bm} list'")
  end
end
