class XfxPreview < Formula
  desc "Rust port of the fx agentic coding CLI (preview channel)"
  homepage "https://github.com/2lab-ai/xfx"
  version "2026.12.23.102510.51308752371.1"
  license "Apache-2.0"

  # Immutable preview identity, rendered from the exact prerelease:
  # tag: preview-2026-12-23-102510-51308752371-1-854be2035b6e
  # source: 854be2035b6e56a9535408eea410b323bd479fd7
  SOURCE_REVISION = "854be2035b6e".freeze

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-23-102510-51308752371-1-854be2035b6e/xfx-macos-aarch64"
      sha256 "402c932da2760e63b7ae6b819c92934a1164956b1edde7ca79c8e88a19b4b537"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-23-102510-51308752371-1-854be2035b6e/xfx-macos-x86_64"
      sha256 "73f01273dc744c86b1520f459bfc2d79c77790842a758526a680ecb08d0f254d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-23-102510-51308752371-1-854be2035b6e/xfx-linux-aarch64"
      sha256 "ed7aba9e0ee63e923930ac4d6ba6c5799fec1b6b0722dc425cf6d257bfc387c1"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-23-102510-51308752371-1-854be2035b6e/xfx-linux-x86_64"
      sha256 "2f6cad2fc9978e0589650df928e689798770c07653d3bbe1e4dc076d9312283c"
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
