class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.23.0604"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-23-0604-d3b77dd2e853/llmux-macos-aarch64"
      sha256 "4780a6d44247a3579d68a075a5aa928548dd5ebf7ec19ba9e2d0a1528065139f"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-23-0604-d3b77dd2e853/llmux-macos-x86_64"
      sha256 "7aa301a20ddf5b3cb3d4c6c1d135bf18bb1b9a1a586e528f84f5e26844f7a44d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-23-0604-d3b77dd2e853/llmux-linux-aarch64"
      sha256 "e7a3328751aeea9f3f95b057ef79f1b33e9fc63e1cd08e8aae260c41672017bc"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-23-0604-d3b77dd2e853/llmux-linux-x86_64"
      sha256 "c83ddf5431b600217f46cbbffcea200392bd86222504de2410ef5f71c2f5c97d"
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
