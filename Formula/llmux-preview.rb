class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.14.0745"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0745-a0a47e3571c2/llmux-macos-aarch64"
      sha256 "5131cb5d63c605176ad5a4fe7722c2973f522a00f42bb636873c37e528ccd898"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0745-a0a47e3571c2/llmux-macos-x86_64"
      sha256 "682aced4b205af8e48e7b0271ae84219bd937dbac20432f3545f5c5507007064"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0745-a0a47e3571c2/llmux-linux-aarch64"
      sha256 "79112d549b99b7e4e21cf979768afc4dbbdf98abae5746e112b59b78b3c425b2"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0745-a0a47e3571c2/llmux-linux-x86_64"
      sha256 "d39edf65c779a9d1199e3844dca9364ffaced659506550877d89462870c64f7f"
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
