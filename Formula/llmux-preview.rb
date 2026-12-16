class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.16.0840"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-0840-d6358a142960/llmux-macos-aarch64"
      sha256 "dcdb8ee90c7df8c693c5533b8e1be3cb19752d966ad856e37d0d576b0f941e0f"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-0840-d6358a142960/llmux-macos-x86_64"
      sha256 "89a59dc0d93172159348674093ff00bbd8f132a256b874be8aebae9359759db9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-0840-d6358a142960/llmux-linux-aarch64"
      sha256 "1d75325d47623eb5bba0f3b66d174d3dab51d0f8e5f5d9f8fa552ce83ffbcabf"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-0840-d6358a142960/llmux-linux-x86_64"
      sha256 "3a2bf190f98d1e0232189acd7efb871a0ee70ce1436a2a5e16acefc3ed25936b"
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
