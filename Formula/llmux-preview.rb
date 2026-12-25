class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.25.0544"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0544-2a9eccb5a5c1/llmux-macos-aarch64"
      sha256 "d29cde17db97023c783f4866e9e4f96bd5b70c1df1fc7040341e9e0716093703"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0544-2a9eccb5a5c1/llmux-macos-x86_64"
      sha256 "fe2944dff003de841197636e910817ceb6757d6a9f45f91cb28c18d73ed6fc39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0544-2a9eccb5a5c1/llmux-linux-aarch64"
      sha256 "15b7fea9c3284a9ecd9acd0d9e858e87cedf90a53e1bc456d128c401074adfcd"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0544-2a9eccb5a5c1/llmux-linux-x86_64"
      sha256 "6767e219a874a588164bf928aa222612a3738a2134fa9cd8e000d3b3c842d8d4"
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
