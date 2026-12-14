class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.14.0418"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0418-777624fcaf56/llmux-macos-aarch64"
      sha256 "a2cc8ef4dcf65d82a96fec61304374027f08d9c569d5ede414f700237adcc7e7"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0418-777624fcaf56/llmux-macos-x86_64"
      sha256 "a4ec641be7d4a523c8dda13e504fcedc05646cb76cf85c702f36dd565a0066e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0418-777624fcaf56/llmux-linux-aarch64"
      sha256 "3711ce62b7c28aaa3d6e4d1296bba4fa7380fc18449b1060571a20a284632a09"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0418-777624fcaf56/llmux-linux-x86_64"
      sha256 "2de26017a6f8dbeff89cd7d17e0ea0a96fc61821efb9433cdcd7b119e0969029"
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
