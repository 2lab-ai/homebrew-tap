class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.28.0518"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-28-0518-1890ac586adc/llmux-macos-aarch64"
      sha256 "16dee72ef3edd3200c1b5c8f9ed5e63b8b915717cfce5448131939cbd7203bbd"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-28-0518-1890ac586adc/llmux-macos-x86_64"
      sha256 "403c749f4b24e8901645ac3d85c55bc494b6b3c7e1e831f2b12cb32da6f3ed6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-28-0518-1890ac586adc/llmux-linux-aarch64"
      sha256 "3213dfdedd8f59ac9cfc7538cc9dfc221ba54f8c1955c60412a3976d452ebea3"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-28-0518-1890ac586adc/llmux-linux-x86_64"
      sha256 "183fd09ac02f290ae84c53043309f295353a8fb8dc475b9656e14fe767e57224"
    end
  end

  link_overwrite "bin/llmux"

  def install
    bin.install Dir["llmux-*"].first => "llmux"
  end

  test do
    assert_match "preview", shell_output("#{bin}/llmux --version")
  end
end
