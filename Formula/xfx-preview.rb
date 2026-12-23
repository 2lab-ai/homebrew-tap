class XfxPreview < Formula
  desc "Rust port of the fx agentic coding CLI (preview channel)"
  homepage "https://github.com/2lab-ai/xfx"
  version "2026.12.23.032001.51236556960.1"
  license "Apache-2.0"

  # Immutable preview identity, rendered from the exact prerelease:
  # tag: preview-2026-12-23-032001-51236556960-1-b2883e256ccc
  # source: b2883e256ccc449c8981b98b1257e1951968db7b
  SOURCE_REVISION = "b2883e256ccc".freeze

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-23-032001-51236556960-1-b2883e256ccc/xfx-macos-aarch64"
      sha256 "10ac47f11166b973606b4d56f634579707ad9fe88a30013e874130241ede32ad"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-23-032001-51236556960-1-b2883e256ccc/xfx-macos-x86_64"
      sha256 "a4aab03d331df070bfb15a8c26a7515b207217dc550af8bfe0e6448d24fa597c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-23-032001-51236556960-1-b2883e256ccc/xfx-linux-aarch64"
      sha256 "91609ad140be0aacab7d6d29a51e4c4c64e9fc2e0e3906e055de60c1be8d7827"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-23-032001-51236556960-1-b2883e256ccc/xfx-linux-x86_64"
      sha256 "3998c4b2bd51b756f84ef749c916d6e435c6225fb92f7f44f478defc32f9728b"
    end
  end

  link_overwrite "bin/xfx"

  def install
    bin.install Dir["xfx-*"].first => "xfx"
  end

  test do
    # `xfx --version` names the build: `xfx <version> (preview <id>)`, where
    # <id> is the release tag's UTC minute and the 12-character revision
    # (YYYY-MM-DD-HHMM-<sha12>). `status --json` carries the same identity.
    assert_match(/ \(preview \d{4}-\d{2}-\d{2}-\d{4}-#{SOURCE_REVISION}\)\z/,
                 shell_output("#{bin}/xfx --version").strip)
    status = JSON.parse(shell_output("#{bin}/xfx status --json"))
    assert_equal "preview", status["build_channel"]
    assert_equal SOURCE_REVISION, status["build_revision"]
  end
end
