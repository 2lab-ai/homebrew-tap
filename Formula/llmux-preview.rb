class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.16.1926"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-1926-125a729e405c/llmux-macos-aarch64"
      sha256 "d58254b124c9e18d1dc486127d0cb3640830408076a766b226b24cad1232b847"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-1926-125a729e405c/llmux-macos-x86_64"
      sha256 "c3887f23dc2c5f57acc770a22754fceec806335be4a1f33f57fcad29972b5fdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-1926-125a729e405c/llmux-linux-aarch64"
      sha256 "0e007641529314f4d02a6e764f42b6624f09a1685821f25e84b97f40906b02c1"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-1926-125a729e405c/llmux-linux-x86_64"
      sha256 "a236cc80b7ea1db4c123586a7e72bc8bf869fd79c42c6633b729cf00157d563b"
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
