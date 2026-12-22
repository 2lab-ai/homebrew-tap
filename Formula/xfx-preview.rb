class XfxPreview < Formula
  desc "Rust port of the fx agentic coding CLI (preview channel)"
  homepage "https://github.com/2lab-ai/xfx"
  version "2026.12.22.163602.51111453816.1"
  license "Apache-2.0"

  # Immutable preview identity, rendered from the exact prerelease:
  # tag: preview-2026-12-22-163602-51111453816-1-8b6292874316
  # source: 8b629287431625f2de35a1d3066f4396c82fba66
  SOURCE_REVISION = "8b6292874316".freeze

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-22-163602-51111453816-1-8b6292874316/xfx-macos-aarch64"
      sha256 "be4adee07d7061209549a6ba6e8dd365615031775b634a9f3d523ee6fd82942d"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-22-163602-51111453816-1-8b6292874316/xfx-macos-x86_64"
      sha256 "44c0a9d879111daa76790444f1c6e605a9a23cf3b56697673515ef6f78ee9902"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-22-163602-51111453816-1-8b6292874316/xfx-linux-aarch64"
      sha256 "ef03e96b39ca04078aa7fbca64da8a2fa7961d46552e31d9d6869da6452c8855"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-22-163602-51111453816-1-8b6292874316/xfx-linux-x86_64"
      sha256 "39687888e92919ae1adbc11a8600fc91d84ee7c4aa4f2ff1102382c7f25594b0"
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
