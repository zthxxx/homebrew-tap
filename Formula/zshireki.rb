class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.4/zshireki_2.1.4_darwin_arm64.tar.gz"
      sha256 "e199f869f4970ba46db980db8d69c6f355a9facdb07d845168f906adf690a278"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.4/zshireki_2.1.4_darwin_amd64.tar.gz"
      sha256 "b8c97352e6b949533637c0034b09b218641a6ebb7eb0d3b1b7dfb0ea216e50f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.4/zshireki_2.1.4_linux_arm64.tar.gz"
      sha256 "5cb12d4a7d5560733609c17a82421fb28ed6fe1587ee8e57dbb40d9221a17dd7"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.4/zshireki_2.1.4_linux_amd64.tar.gz"
      sha256 "69860d712732879a769d86089a5caf5e866b518f4ff8951f0dfe87a6b92e172b"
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
