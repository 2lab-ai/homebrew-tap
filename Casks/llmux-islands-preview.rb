cask "llmux-islands-preview" do
  version "2026.12.24.0742"
  name "llmux islands (preview)"
  desc "Preview build of the desktop app for viewing llmux account usage"
  homepage "https://github.com/2lab-ai/llmux"

  conflicts_with cask: "llmux-islands"
  depends_on formula: "2lab-ai/tap/llmux-preview"

  on_macos do
    sha256 "79aeebaabb981d1f80db14d831ca1cd7875ceab11869ff8cbffbd73f4502ed5c"
    url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0742-baea72501657/LlmuxIslands-#{version}.zip"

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
    on_arm { sha256 "7c3c7e00b6f9edd87bf3bb43ddd63443ac4d7d6a107afd22c92afb9bbd43598d" }
    on_intel { sha256 "44759e9568e3e1b264646ae91fd1d348bd7822272e12658148577cd3534576e1" }
    url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0742-baea72501657/llmux-islands-linux-#{arch}.tar.gz"

    binary "llmux-islands-linux"
    artifact "io.twolab.LlmuxIslands.desktop",
             target: "#{ENV.fetch("HOMEBREW_XDG_DATA_HOME", "~/.local/share")}/applications/io.twolab.LlmuxIslands.homebrew.desktop"

    preflight_steps do
      # A rollback reruns these steps on the old link and the edited desktop file.
      symlink "opt/llmux-preview/bin/llmux", "llmux", source_base: :homebrew_prefix, overwrite: true
      # A desktop session can lack Homebrew on PATH or have another installation first.
      inreplace "io.twolab.LlmuxIslands.desktop", /^Name=.*$/, "Name=llmux Islands (Homebrew Preview)"
      inreplace "io.twolab.LlmuxIslands.desktop", /^Exec=.*$/,
                'Exec="{{HOMEBREW_PREFIX}}/bin/llmux-islands-linux"'
      inreplace "io.twolab.LlmuxIslands.desktop", /^Icon=.*$/,
                "Icon={{staged_path}}/io.twolab.LlmuxIslands.svg"
    end

    caveats <<~EOS
      Requires glibc 2.39+, Qt 6.8+, KDE Kirigami 6 and LayerShellQt 6.
      See https://github.com/2lab-ai/llmux/blob/main/llmux-islands-linux/README.md for runtime packages.
      Launch llmux-islands-linux or open llmux Islands (Homebrew Preview) in your application menu.
    EOS
  end
end
