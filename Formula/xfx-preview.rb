class XfxPreview < Formula
  desc "Rust port of the fx agentic coding CLI (preview channel)"
  homepage "https://github.com/2lab-ai/xfx"
  version "2026.12.25.022925.51709620038.1"
  license "Apache-2.0"

  # Immutable preview identity, rendered from the exact prerelease:
  # tag: preview-2026-12-25-022925-51709620038-1-a164ef29badc
  # source: a164ef29badce9c554eb71037d63a4852e65a223
  SOURCE_REVISION = "a164ef29badc".freeze

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-25-022925-51709620038-1-a164ef29badc/xfx-macos-aarch64"
      sha256 "8701961c61d98b76f1dc7c2a24cf7cba5a4c4fc7cea686cface5dc486ff8ce79"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-25-022925-51709620038-1-a164ef29badc/xfx-macos-x86_64"
      sha256 "412b3211b2a5fede8b88729623877cf581c5feeae7693bf5ef9294766deeffa2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-25-022925-51709620038-1-a164ef29badc/xfx-linux-aarch64"
      sha256 "4db1f1a98a1f0cbccd4acc7406d4c2798f821e904605174720ae14c54ed42216"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-25-022925-51709620038-1-a164ef29badc/xfx-linux-x86_64"
      sha256 "1de0b649260aedba094835616bbccf8fbe4f005240f4d8404d985ba0255e212c"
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
