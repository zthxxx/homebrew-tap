class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.0.0-beta.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.4/zshireki_2.0.0-beta.4_darwin_arm64.tar.gz"
      sha256 "0ed4fe742d2686c7a089ab08e26567fb2daa7004a5694b135ca92a99cd697be5"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.4/zshireki_2.0.0-beta.4_darwin_amd64.tar.gz"
      sha256 "a323bb2fa583c9979e13c00056b5531aeca7e7cdf5c1f8849183103c545ff6aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.4/zshireki_2.0.0-beta.4_linux_arm64.tar.gz"
      sha256 "db78beae8f331c907d1cbb177f15aa5a149872b2ab0e0c8b061338eb35cf080b"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.4/zshireki_2.0.0-beta.4_linux_amd64.tar.gz"
      sha256 "8a2d7946c8221845e6bc51cb859032d34ac9a6e411b1abeb05ae6b83b6aff30b"
    end
  end

  def install
    bin.install "zshireki"
    pkgshare.install "plugin/zshireki.plugin.zsh" => "zshireki.zsh"
  end

  def post_install
    system bin/"zshireki", "setup", "--best-effort", "--plugin", opt_pkgshare/"zshireki.zsh"
  end

  def caveats
    <<~EOS
      To enable zshireki in ~/.zshrc, run:
        zshireki setup

      It adapts to Oh My Zsh, Zinit, Antigen, or a plain ~/.zshrc, preserves
      symlinks, and migrates zsh-history-enquirer lines it can edit safely.
      When it cannot edit ~/.zshrc safely, it changes nothing and prints the
      exact lines to add or remove.

      Or add this line to ~/.zshrc manually (zero subprocess forks at startup):
        source "#{opt_pkgshare}/zshireki.zsh"

      To customize the keybinding (default: ^R), set ZSHIREKI_KEYBIND before sourcing:
        ZSHIREKI_KEYBIND='^[r'
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zshireki --version")
    assert_predicate pkgshare/"zshireki.zsh", :exist?
    init_script = shell_output("#{bin}/zshireki init zsh")
    assert_match "zle -N", init_script
    assert_match "bindkey", init_script
  end
end
