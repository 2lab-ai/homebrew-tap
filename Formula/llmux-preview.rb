class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.25.0203"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0203-17dcb091fa4b/llmux-macos-aarch64"
      sha256 "510fb172f6bdabe9015d4e4257f7644b8da9ab9994656f02c9a33b9239318bb8"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0203-17dcb091fa4b/llmux-macos-x86_64"
      sha256 "8f1c17104df41e4eb1ed6b9e381d9c5e0a1a8ae3e4ba076f2c389efff1ee6996"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0203-17dcb091fa4b/llmux-linux-aarch64"
      sha256 "27f0feeb54b0157c5e8a10ee892a2627da79dbe8fa6f2d1ee05b861f17651ec3"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0203-17dcb091fa4b/llmux-linux-x86_64"
      sha256 "72e592007b37709de434d8c4ae71fd6bb7bb0261c284d6cef6c56208be461209"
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
