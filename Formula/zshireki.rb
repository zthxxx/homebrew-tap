class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.5/zshireki_2.1.5_darwin_arm64.tar.gz"
      sha256 "9cdf069852936eb435b5a61bce0102f9a05af5ebb3d71f66cd31e66801f418d0"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.5/zshireki_2.1.5_darwin_amd64.tar.gz"
      sha256 "de211cc0b68d88990ae2a5e05990bd603993ad167ba1ba7577e0cf240f8fe14a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.5/zshireki_2.1.5_linux_arm64.tar.gz"
      sha256 "2ca3046ce36fd7af16a1838c3a362e747cdcbce1d23831bff25d202e1f3ed538"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.5/zshireki_2.1.5_linux_amd64.tar.gz"
      sha256 "a52c2493fa82fafe439be7e30756e293a55e6684811a08cb4f685c4c1c1ab636"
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
