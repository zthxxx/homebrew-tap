class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.0.0-beta.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.3/zshireki_2.0.0-beta.3_darwin_arm64.tar.gz"
      sha256 "fc351c67960dff0fe129b0df3be902055f5cae8883424bbbf49029fd7898bc13"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.3/zshireki_2.0.0-beta.3_darwin_amd64.tar.gz"
      sha256 "4f4ae8468ae55a9d7722ae7344d9679386923838462306a8ec78cbd32e015975"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.3/zshireki_2.0.0-beta.3_linux_arm64.tar.gz"
      sha256 "65b885d515c38ab93104a472aeabd1287ade75b55d999afe91b8df3dd36f835c"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.3/zshireki_2.0.0-beta.3_linux_amd64.tar.gz"
      sha256 "2557a4aebaf7718c44ef41ecaa29c50a0dbc57b4302a174398c1dda4fd1d2e87"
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
