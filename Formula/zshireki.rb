class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0/zshireki_2.0.0_darwin_arm64.tar.gz"
      sha256 "d261f196c7f37ccf291eaf2155bd9bfd0641f82307af0ba45188de0d7d723284"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0/zshireki_2.0.0_darwin_amd64.tar.gz"
      sha256 "52ec54f5a931181c2e68ad45d98f4e92c5e8fa6dc392166eeaf06a15f115edf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0/zshireki_2.0.0_linux_arm64.tar.gz"
      sha256 "2222ae1bca5c283e12579c397f9b049ff95af4eec4a014e59173476c5b401e61"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0/zshireki_2.0.0_linux_amd64.tar.gz"
      sha256 "3dce4f4e4ff7508fb0ff8b2633bd7a5bbcaebac864824a13b0146fc52d615142"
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
