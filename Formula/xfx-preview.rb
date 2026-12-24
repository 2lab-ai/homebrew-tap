class XfxPreview < Formula
  desc "Rust port of the fx agentic coding CLI (preview channel)"
  homepage "https://github.com/2lab-ai/xfx"
  version "2026.12.24.124818.51588245430.1"
  license "Apache-2.0"

  # Immutable preview identity, rendered from the exact prerelease:
  # tag: preview-2026-12-24-124818-51588245430-1-402e101c6808
  # source: 402e101c6808eb91928e9514a449cdd20e30b080
  SOURCE_REVISION = "402e101c6808".freeze

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-24-124818-51588245430-1-402e101c6808/xfx-macos-aarch64"
      sha256 "4d850536aec0c6c07454842161d1a0552ea61fc809b4237d009c9558d907d3ce"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-24-124818-51588245430-1-402e101c6808/xfx-macos-x86_64"
      sha256 "6c87c2c155a04ddcfcd0078ca50fdb8bd7e2c97f56664ee7bbb177baf201bace"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-24-124818-51588245430-1-402e101c6808/xfx-linux-aarch64"
      sha256 "78b366052347350d789bf6fb29e783907673105f407ceba54943290a16ea508b"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-24-124818-51588245430-1-402e101c6808/xfx-linux-x86_64"
      sha256 "9ab39d682eb95d965b548f82de1a6cad1aaa2dcf10685992b7c1dbe895048621"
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
