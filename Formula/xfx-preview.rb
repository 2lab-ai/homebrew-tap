class XfxPreview < Formula
  desc "Rust port of the fx agentic coding CLI (preview channel)"
  homepage "https://github.com/2lab-ai/xfx"
  version "2026.12.20.174822.50658918020.1"
  license "Apache-2.0"

  # Immutable preview identity, rendered from the exact prerelease:
  # tag: preview-2026-12-20-174822-50658918020-1-dcea59ca6c31
  # source: dcea59ca6c310d3329f979b6f9f31e5d979d6f10
  SOURCE_REVISION = "dcea59ca6c31".freeze

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-20-174822-50658918020-1-dcea59ca6c31/xfx-macos-aarch64"
      sha256 "612849fa4f7ceafefa3ce9454a94f525d5343e033fcdf245ca7e5b4ffb913ba8"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-20-174822-50658918020-1-dcea59ca6c31/xfx-macos-x86_64"
      sha256 "c3ee085f2c96002833d5c7a488dbd49e1906cb552ae2c8f5b8efdc2e0f0f444b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-20-174822-50658918020-1-dcea59ca6c31/xfx-linux-aarch64"
      sha256 "0a4559113cb6e07aafca62be7e43ba92b7bfc986878584ede7ac5f5d59e5555a"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-20-174822-50658918020-1-dcea59ca6c31/xfx-linux-x86_64"
      sha256 "40e44a828c0d69497d62c32803bc23bc391a691dbd1441a67b974092d320edfa"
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
