class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.29.0647"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0647-71242e3e07d8/llmux-macos-aarch64"
      sha256 "3f8f09124e793bf14715c2f3392a35f86f275cf7fac37bb2b8c38995c083dcb7"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0647-71242e3e07d8/llmux-macos-x86_64"
      sha256 "5f16f79c73e954e4df63a867e99788ba7d8f1617b6da0ef5dd687160cb7d4f29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0647-71242e3e07d8/llmux-linux-aarch64"
      sha256 "7c4115c149f8390a2f3946ffe7ba88b6e31e37500412a243f6ea2bcfb14a2e4b"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0647-71242e3e07d8/llmux-linux-x86_64"
      sha256 "b5ce64a051a96507e4041eddc58a05145aa004b979f6b773241fe27f3aafa05f"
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
