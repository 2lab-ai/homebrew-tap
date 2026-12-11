class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.11.1344"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-11-1344-67b023bd6117/llmux-macos-aarch64"
      sha256 "99890c38388d5373152b61e442ac55908f842f4f1b6e30471378d2dc8f86422b"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-11-1344-67b023bd6117/llmux-macos-x86_64"
      sha256 "66413ffac9f209784a049619cafc6b148adc28ff4be9790b72e634d5bff718e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-11-1344-67b023bd6117/llmux-linux-aarch64"
      sha256 "a4f5d09990358ec6ce6ab574b6d4b5dc82bb3d15a0ddab9e2667d6fb8d408a29"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-11-1344-67b023bd6117/llmux-linux-x86_64"
      sha256 "883859f08d366954760f1249be45541bb1527e3e0d9b937fe3b92b862da00beb"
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
