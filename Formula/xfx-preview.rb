class XfxPreview < Formula
  desc "Rust port of the fx agentic coding CLI (preview channel)"
  homepage "https://github.com/2lab-ai/xfx"
  version "2026.12.30.144433.52772937358.1"
  license "Apache-2.0"

  # Immutable preview identity, rendered from the exact prerelease:
  # tag: preview-2026-12-30-144433-52772937358-1-9eca96cb1a2e
  # source: 9eca96cb1a2ef5762f57ebf52058f2b06b626ca0
  SOURCE_REVISION = "9eca96cb1a2e".freeze

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-30-144433-52772937358-1-9eca96cb1a2e/xfx-macos-aarch64"
      sha256 "a585a8fa33c7ca0341b75c3f0ff271d211660e671d4a68f2851a21882a37d38c"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-30-144433-52772937358-1-9eca96cb1a2e/xfx-macos-x86_64"
      sha256 "77a616e43c7224b14fa2af0091529b91117f1b8693d056ba4ae0ed6661759e48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-30-144433-52772937358-1-9eca96cb1a2e/xfx-linux-aarch64"
      sha256 "0e94b7200e431570594d93c6cc978c21aa5ac7b0a10fb1d477c826aa93340d78"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-30-144433-52772937358-1-9eca96cb1a2e/xfx-linux-x86_64"
      sha256 "c89853850c70c131a6d43df0f4c7fcde570a7bc99a0b85abb43316c7581a6dd7"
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
