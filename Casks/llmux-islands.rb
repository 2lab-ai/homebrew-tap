cask "llmux-islands" do
  version "0.2.29"
  name "llmux islands"
  desc "Desktop app for viewing llmux account usage and managing subscriptions"
  homepage "https://github.com/2lab-ai/llmux"

  conflicts_with cask: "llmux-islands-preview"
  depends_on formula: "2lab-ai/tap/llmux"

  on_macos do
    sha256 "af08683b5b40d33b73e63d16ee76838888e6af2312fa175ee6a0a8e368c75621"
    url "https://github.com/2lab-ai/llmux/releases/download/v#{version}/LlmuxIslands-#{version}.zip"

    app "LlmuxIslands.app"

    postflight_steps do
      # Ad-hoc signed (no Developer ID notarization yet): drop the download
      # quarantine so Gatekeeper allows first launch.
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{appdir}}/LlmuxIslands.app"]
    end

    uninstall quit: "ai.2lab.LlmuxIslands"

    zap trash: [
      "~/Library/Application Support/ai.2lab.LlmuxIslands",
      "~/Library/Caches/ai.2lab.LlmuxIslands",
      "~/Library/Preferences/ai.2lab.LlmuxIslands.plist",
    ]
  end

  on_linux do
    arch arm: "aarch64", intel: "x86_64"
    on_arm { sha256 "447a494b2b03644ce8ab77326fffb79855e3f4e152b1dd5710c5e86f3d0e51fb" }
    on_intel { sha256 "1d331bded34794980765ae1716c32d0a4f28b9ddd02ad487da9e5a5f67d08659" }
    url "https://github.com/2lab-ai/llmux/releases/download/v#{version}/llmux-islands-linux-#{arch}.tar.gz"

    binary "llmux-islands-linux"
    artifact "io.twolab.LlmuxIslands.desktop",
             target: "#{ENV.fetch("HOMEBREW_XDG_DATA_HOME", "~/.local/share")}/applications/io.twolab.LlmuxIslands.homebrew.desktop"

    preflight_steps do
      # A rollback reruns these steps on the old link and the edited desktop file.
      symlink "opt/llmux/bin/llmux", "llmux", source_base: :homebrew_prefix, overwrite: true
      # A desktop session can lack Homebrew on PATH or have another installation first.
      inreplace "io.twolab.LlmuxIslands.desktop", /^Name=.*$/, "Name=llmux Islands (Homebrew)"
      inreplace "io.twolab.LlmuxIslands.desktop", /^Exec=.*$/,
                'Exec="{{HOMEBREW_PREFIX}}/bin/llmux-islands-linux"'
      inreplace "io.twolab.LlmuxIslands.desktop", /^Icon=.*$/,
                "Icon={{staged_path}}/io.twolab.LlmuxIslands.svg"
    end

    caveats <<~EOS
      Requires glibc 2.39+, Qt 6.8+, KDE Kirigami 6 and LayerShellQt 6.
      See https://github.com/2lab-ai/llmux/blob/main/llmux-islands-linux/README.md for runtime packages.
      Launch llmux-islands-linux or open llmux Islands (Homebrew) in your application menu.
    EOS
  end
end
