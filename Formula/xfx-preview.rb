class XfxPreview < Formula
  desc "Rust port of the fx agentic coding CLI (preview channel)"
  homepage "https://github.com/2lab-ai/xfx"
  version "2026.12.28.125030.52298560103.1"
  license "Apache-2.0"

  # Immutable preview identity, rendered from the exact prerelease:
  # tag: preview-2026-12-28-125030-52298560103-1-35e41109e121
  # source: 35e41109e121527c53b747080d413d96b5582f60
  SOURCE_REVISION = "35e41109e121".freeze

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-28-125030-52298560103-1-35e41109e121/xfx-macos-aarch64"
      sha256 "2a6608ce693df3509ec14066c461ee2faf6d873eddaeb64afa3b3a50355fb0fc"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-28-125030-52298560103-1-35e41109e121/xfx-macos-x86_64"
      sha256 "ae7c9def8dcaa68339936d1380e3233ed150be3c735d52f8497e8bfa9e65f75d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-28-125030-52298560103-1-35e41109e121/xfx-linux-aarch64"
      sha256 "a8cf58f498f391a1d3bb76f4fb258dcbe92eac6e8465287fe5ad8b1e58413cab"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/preview-2026-12-28-125030-52298560103-1-35e41109e121/xfx-linux-x86_64"
      sha256 "9594ce77ca773e51183b5f0566bc1cf2a85a3b28acc974066d1d2568e5310e6a"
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
