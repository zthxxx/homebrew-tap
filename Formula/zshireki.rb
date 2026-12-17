class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.2/zshireki_2.1.2_darwin_arm64.tar.gz"
      sha256 "f64adc7c5c741fad872ec071b4c8306af9c06e0861db8bc9bb0e55b97d7f802c"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.2/zshireki_2.1.2_darwin_amd64.tar.gz"
      sha256 "78c31eff0a0dad09b67de2e64070cbc7965fcce5c65ce3367be1248c60511d77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.2/zshireki_2.1.2_linux_arm64.tar.gz"
      sha256 "a3bec167b2e0cc2c791e61f50d2a4144e219ed1ae69446043f3e1cb8be424c02"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.2/zshireki_2.1.2_linux_amd64.tar.gz"
      sha256 "6b1ccf130a3a638540e7f9497f2fd3087f8952175708ccc2f86a7baadddb17f4"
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
