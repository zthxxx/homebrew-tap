class Zshireki < Formula
  desc "Lightweight inline Zsh history search widget replacing Ctrl+R"
  homepage "https://zshireki.zthxxx.me"
  version "2.0.0-beta.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.2/zshireki_2.0.0-beta.2_darwin_arm64.tar.gz"
      sha256 "4f40f1710e3d4cb34f2fa63e2f28660cb35b49fffa61e1b2abc5fef836512ec4"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.2/zshireki_2.0.0-beta.2_darwin_amd64.tar.gz"
      sha256 "0733e28792a92d9ef875b0130b77d83cd3d362eb88404abc1ae2966ac1219127"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.2/zshireki_2.0.0-beta.2_linux_arm64.tar.gz"
      sha256 "76037ec14f44c8220a101581b664e69cbc40bb2952b29a666e837a82d5c2ef55"
    end

    on_intel do
      url "https://github.com/zthxxx/zshireki/releases/download/v2.0.0-beta.2/zshireki_2.0.0-beta.2_linux_amd64.tar.gz"
      sha256 "8aa4d80c8d0001a2e028bccfd2d79c4233908fac033df84cefd9efb70f52bb26"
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
