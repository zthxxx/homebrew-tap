class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.1/zshireki_2.1.1_darwin_arm64.tar.gz"
      sha256 "73dc74b8af3155ebd3ab57fe0a18bee5534322a87dc27bade1a9ba7b7f1a0078"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.1/zshireki_2.1.1_darwin_amd64.tar.gz"
      sha256 "a089d6b916d12dbc5244cd8256d8439dec2260ff05d5ba7d79334a57db31c448"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.1/zshireki_2.1.1_linux_arm64.tar.gz"
      sha256 "1791ce75f79d63ea43dd0b0ac50a287cd92c12702bfaca42f4054dfd311a9924"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.1.1/zshireki_2.1.1_linux_amd64.tar.gz"
      sha256 "8ece206335e592ab65ea9279a2ecdbe7fd5d29f2f4ef573ecb5f464e84ace6fa"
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
