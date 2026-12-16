class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.1.0-beta.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.0-beta.1/zshireki_2.1.0-beta.1_darwin_arm64.tar.gz"
      sha256 "29fd6f0999b11314fb1df9c95b2dabfd924fc66a6b4dfe79a04457528c9ee3e3"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.0-beta.1/zshireki_2.1.0-beta.1_darwin_amd64.tar.gz"
      sha256 "624ba0c688d0140af93dfbc6d257aafae4af00c3a18e361b45e10d10f72085af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.0-beta.1/zshireki_2.1.0-beta.1_linux_arm64.tar.gz"
      sha256 "ae9f9f8e76a4a777c1c98e750c379d38ca444bc75f05a15136134397908fdd19"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.0-beta.1/zshireki_2.1.0-beta.1_linux_amd64.tar.gz"
      sha256 "eb7b86393efa6947fc482e971a1584ef6731bb5b3d5bf4f71e4f884ec8134a30"
    end
  end

  def install
    bin.install "zshireki"
    pkgshare.install "plugin/zshireki.plugin.zsh"
    # zshireki.zsh keeps rc lines and the history_enquire shim written for 2.0.0 working.
    pkgshare.install_symlink pkgshare/"zshireki.plugin.zsh" => "zshireki.zsh"
  end

  def post_install
    system bin/"zshireki", "setup", "--best-effort", "--plugin", opt_pkgshare/"zshireki.plugin.zsh"
  end

  def caveats
    <<~EOS
      To enable zshireki in ~/.zshrc, run:
        zshireki setup

      It uses the plugin syntax of Oh My Zsh, Zinit, or Antigen (or one
       line in a plain ~/.zshrc), preserves
      symlinks, and migrates zsh-history-enquirer lines it can edit safely.
      When it cannot edit ~/.zshrc safely, it changes nothing and prints the
      exact lines to add or remove.

      Or add this line to ~/.zshrc manually (zero subprocess forks at startup):
        source "#{opt_pkgshare}/zshireki.plugin.zsh"

      To customize the keybinding (default: ^R), set ZSHIREKI_KEYBIND before sourcing:
        ZSHIREKI_KEYBIND='^[r'

      Before , run  to remove its ~/.zshrc block.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zshireki --version")
    assert_predicate pkgshare/"zshireki.plugin.zsh", :exist?
    assert_predicate pkgshare/"zshireki.zsh", :symlink?
    init_script = shell_output("#{bin}/zshireki init zsh")
    assert_match "zle -N", init_script
    assert_match "bindkey", init_script
  end
end
