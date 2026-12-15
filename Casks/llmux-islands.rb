cask "llmux-islands" do
  version "0.2.28"
  name "llmux islands"
  desc "Desktop app for viewing llmux account usage and managing subscriptions"
  homepage "https://github.com/2lab-ai/llmux"

  conflicts_with cask: "llmux-islands-preview"
  depends_on formula: "2lab-ai/tap/llmux"

  on_macos do
    sha256 "30fc94fc9d57b890b1bb3777466c0c576fc8d4590b10210918dd11442fed3740"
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
    on_arm { sha256 "ae304b985fe0a38b05707e1d0c6b3722f8d4017db315243f74426f920730ceb0" }
    on_intel { sha256 "08d3b6c340a402321f6a6c7b00dd2a3308bb60247f5c32b41f79be4b376ab19b" }
    # Only 0.2.28 shipped the Linux companion after the macOS app and CLI.
    url "https://github.com/2lab-ai/llmux/releases/download/islands-linux-v#{version}/llmux-islands-linux-#{arch}.tar.gz"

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
