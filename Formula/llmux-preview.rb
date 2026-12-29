class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.29.0609"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0609-30036b54b8f3/llmux-macos-aarch64"
      sha256 "c780954588c411a09259733fc27ceafa7a6a400733164e61c4f7c15e18ee8c21"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0609-30036b54b8f3/llmux-macos-x86_64"
      sha256 "617e939a8aeb0a61ea746bc256d6450f69173e90b740307e5332580673b31154"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0609-30036b54b8f3/llmux-linux-aarch64"
      sha256 "e73e8b920ed11b1a59450747fd6cdcb67ac24a4b535009a6b3ee932c18284302"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0609-30036b54b8f3/llmux-linux-x86_64"
      sha256 "a15a5be2a4faf00e2a5279a997df639253a21b93c6e2cadcbdbccfa0098fcf5a"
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
