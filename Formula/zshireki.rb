class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.2.0/zshireki_2.2.0_darwin_arm64.tar.gz"
      sha256 "60a967ff4877e75aab3b02113e2d2a3cbbe2d118dba6bb9ff8eb725e0194c8bb"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.2.0/zshireki_2.2.0_darwin_amd64.tar.gz"
      sha256 "bf512a912a20d63f3ddceebb7bede527cf166272aaa06839ddef963b4e21e4fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.2.0/zshireki_2.2.0_linux_arm64.tar.gz"
      sha256 "17cf5d0d315e04904fffd0b2f561a1a9f9c9d569567fb74ac6f64e2e4711dc24"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.2.0/zshireki_2.2.0_linux_amd64.tar.gz"
      sha256 "e44427e1ca7320f9aef7fefd6efcfdcda77c3ee271d6e21d3393587a88f67219"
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
