class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.24.0431"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0431-fa83b17853e7/llmux-macos-aarch64"
      sha256 "f3f357fbe90eab552274dcd34014c3e1acd71798cd8685af037e34743e30598f"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0431-fa83b17853e7/llmux-macos-x86_64"
      sha256 "21327e4b929d817e188350e5c1ae9e1e6b2cb1ff34fba9b2d4c680ad27066b82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0431-fa83b17853e7/llmux-linux-aarch64"
      sha256 "9729ca4bcad4497cbb1c5f12203ab9babc58f2a46c3c4377ece892da4be8b13a"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0431-fa83b17853e7/llmux-linux-x86_64"
      sha256 "ddef2dd5f33cf225c434ecbaa44cb315a1cff8cab5d849ccc4d9f99a854166d3"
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
