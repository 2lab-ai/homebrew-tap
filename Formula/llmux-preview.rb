class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.14.1036"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-1036-398b67ae8c0e/llmux-macos-aarch64"
      sha256 "664f5f7408a9eec26b74693c7b7b8cde76118d03305f1e3c47ef22007ab75333"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-1036-398b67ae8c0e/llmux-macos-x86_64"
      sha256 "b87abe10f010039564c83b87d9d9a63b43cc9a87de0c2d1c534fd8bca5cdade7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-1036-398b67ae8c0e/llmux-linux-aarch64"
      sha256 "e5d5ed1a64133096656f5053f82974824a847ee743b781f9dcf7c3e02fce3e22"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-1036-398b67ae8c0e/llmux-linux-x86_64"
      sha256 "1ea887848cdcbdf491054d84fec6202135277aedac9098e73a88c890988adc55"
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
