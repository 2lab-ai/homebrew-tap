class XfxPreview < Formula
  desc "Rust port of the fx agentic coding CLI (preview channel)"
  homepage "https://github.com/2lab-ai/xfx"
  version "2026.12.19.102225.50475774857.1"
  license "Apache-2.0"

  # Immutable preview identity, rendered from the exact prerelease:
  # tag: preview-2026-12-19-102225-50475774857-1-774bf1c6ddca
  # source: 774bf1c6ddcafe6cff3b3ca455a0be8cd7963691
  SOURCE_REVISION = "774bf1c6ddca".freeze

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-19-102225-50475774857-1-774bf1c6ddca/xfx-macos-aarch64"
      sha256 "7957e9d8566ed25b1288ac5ed70f5ed4176328528c56b5278e5c0261e1b60c8f"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-19-102225-50475774857-1-774bf1c6ddca/xfx-macos-x86_64"
      sha256 "a75d2d29dd826877c0f40213d031d1b53c5625b846b4478fd54ea21521ba81b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-19-102225-50475774857-1-774bf1c6ddca/xfx-linux-aarch64"
      sha256 "600753a406138aedaf7affdf2aa8691fed249bf6830341c643b6ed56c2fdb1cc"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-19-102225-50475774857-1-774bf1c6ddca/xfx-linux-x86_64"
      sha256 "73bcbc0ea08d52f018b1f4268e6ff8354dc6bd159c168bf1296f100707718374"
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
