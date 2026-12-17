class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.17.0921"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0921-152db987053d/llmux-macos-aarch64"
      sha256 "4a2cf0d50a66eb7b4bb4ada32f9010b8066ad474ca89d0304546ead9babb556f"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0921-152db987053d/llmux-macos-x86_64"
      sha256 "05190f47a7425bad462ea4655a4b29176e70a21c88320a11e8c7251a639b1c8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0921-152db987053d/llmux-linux-aarch64"
      sha256 "ec048c26e0790d1e89669771528e0a7fc4fda3dd893940e2e55731d0fc3753b1"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0921-152db987053d/llmux-linux-x86_64"
      sha256 "3ac07a822956b2dd4445fe7a00dabb0ed8a79f99cb70f77f14103d1e5754afad"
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
