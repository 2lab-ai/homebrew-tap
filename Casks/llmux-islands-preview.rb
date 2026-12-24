cask "llmux-islands-preview" do
  version "2026.12.24.0431"
  name "llmux islands (preview)"
  desc "Preview build of the desktop app for viewing llmux account usage"
  homepage "https://github.com/2lab-ai/llmux"

  conflicts_with cask: "llmux-islands"
  depends_on formula: "2lab-ai/tap/llmux-preview"

  on_macos do
    sha256 "98b14b9530338826d0352335047b40de202bf3b9ce52e35b170db41fdf47e3e9"
    url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0431-fa83b17853e7/LlmuxIslands-#{version}.zip"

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
    on_arm { sha256 "d7302509dd9135147548ed50bd03f218a0d691f0ec2eee0446614456035a7da9" }
    on_intel { sha256 "0a50aea121c3a6f37d4c93320cd5a4323ae40f24077b44ce394517d247cf809e" }
    url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0431-fa83b17853e7/llmux-islands-linux-#{arch}.tar.gz"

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
