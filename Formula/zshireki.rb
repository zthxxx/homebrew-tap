class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.0/zshireki_2.1.0_darwin_arm64.tar.gz"
      sha256 "f58770ab39ab74cf249056cae6f680dcaac56f0910692a8279154ac6f1ff787e"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.0/zshireki_2.1.0_darwin_amd64.tar.gz"
      sha256 "149d25a5f1224763503129bd806462ac1cc08374824bee5500c73cf525c293f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.0/zshireki_2.1.0_linux_arm64.tar.gz"
      sha256 "77730f348a8f51e92dd394f8c690ea01f6dbf24afb91bea3943ff5c82416a5d1"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.0/zshireki_2.1.0_linux_amd64.tar.gz"
      sha256 "da4029a643da8ba34b7a6c58d87887f5aaa00365a4defb6a214639ac3d6c7326"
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
