class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.3/zshireki_2.1.3_darwin_arm64.tar.gz"
      sha256 "63c94213c2fa66f5c3cbc28f8255d2484178315aa3458e2c65a678b4be2b6a71"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.3/zshireki_2.1.3_darwin_amd64.tar.gz"
      sha256 "c3552021c383447fa2ae0b22fcc69efc471edc297b8a9c6363014f9a77da6ac8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.3/zshireki_2.1.3_linux_arm64.tar.gz"
      sha256 "d4ab06292469671dd131b14d3c9936bdc9b34413c7c2fb3e1cfa3eb0c3c61d37"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.3/zshireki_2.1.3_linux_amd64.tar.gz"
      sha256 "ee3997259abd7096c65b01b0880db0cbbd94e22edcb92be11978e7ba57fe0fd9"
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
      `source` line in a plain ~/.zshrc), preserves
      symlinks, and migrates zsh-history-enquirer lines it can edit safely.
      When it cannot edit ~/.zshrc safely, it changes nothing and prints the
      exact lines to add or remove.

      Or add this line to ~/.zshrc manually (zero subprocess forks at startup):
        source "#{opt_pkgshare}/zshireki.plugin.zsh"

      To customize the keybinding (default: ^R), set ZSHIREKI_KEYBIND before sourcing:
        ZSHIREKI_KEYBIND='^[r'

      Before `brew uninstall zshireki`, run `zshireki uninstall-self` to remove its ~/.zshrc block.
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
