class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.15.1303"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1303-2b20b049bbca/llmux-macos-aarch64"
      sha256 "6dcf965e558c21ef02416eb0ab034158b86dbbd748fc535f817486637c90479f"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1303-2b20b049bbca/llmux-macos-x86_64"
      sha256 "4f37d513de9a7ed51f3c425a3ad991a8e83f9fc23e1a4bb2c0df4b9c21a2c2c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1303-2b20b049bbca/llmux-linux-aarch64"
      sha256 "b4b69964e0f59c49095c458c79d993e6bc1942f09ab62a7a6c5d79c86762e84f"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1303-2b20b049bbca/llmux-linux-x86_64"
      sha256 "581ad5b096175bfe853f6c9442a455f530cc1ff0d041e83d16e4ad168f48b7e1"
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
