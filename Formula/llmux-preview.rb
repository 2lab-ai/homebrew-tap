class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.24.0742"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0742-baea72501657/llmux-macos-aarch64"
      sha256 "9e726c2d46c6c609c5fabffb297946f2495d9533548e7710192dc95697fa1552"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0742-baea72501657/llmux-macos-x86_64"
      sha256 "153b560b500c8f34547c7972ed0a50e70a38c146aedfd60601f34ce91390c548"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0742-baea72501657/llmux-linux-aarch64"
      sha256 "89a65f17d641f4da304ed276fa420c4dcd9129f5f207f6c977ed82c912f3698a"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-24-0742-baea72501657/llmux-linux-x86_64"
      sha256 "31fae9a47a0b2df8770938af0ce401d978c338819f9940484b6c048e24afa4c0"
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
