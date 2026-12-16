class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.0.0-beta.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.1/zshireki_2.0.0-beta.1_darwin_arm64.tar.gz"
      sha256 "a60ec42e947f587dc197139f8c1411035acdadf42838a791475d0453aa5ad697"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.1/zshireki_2.0.0-beta.1_darwin_amd64.tar.gz"
      sha256 "09afac3dc5b3c77c9cf34ef34ea0ea6257ce899b41685bdd1fe92cfa3f7ccb93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.1/zshireki_2.0.0-beta.1_linux_arm64.tar.gz"
      sha256 "4a3f4d79f50724984cc364ded45c938dee9948a6a22ef055806ef8c4d410e9f5"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.1/zshireki_2.0.0-beta.1_linux_amd64.tar.gz"
      sha256 "446e0e5fc700fe82e2b202cf7c191beb74723c9a78c9c2959e005d03cd7863bf"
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
      zshireki automatically configures ~/.zshrc when permitted (adapting to
      Oh My Zsh, Zinit, Antigen, or direct source while preserving symlinks).

      On sandboxed macOS Homebrew where post_install cannot write to /home/runner, run:
        zshireki setup

      Or manually add the following line to your ~/.zshrc (zero subprocess forks at startup):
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
