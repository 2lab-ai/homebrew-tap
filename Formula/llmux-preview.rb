class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.16.0421"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-0421-b9515e8129d8/llmux-macos-aarch64"
      sha256 "074ea7d2a32fc98535db4b59d9f637d3594efc7fc8c723b731d68b19a508c9fe"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-0421-b9515e8129d8/llmux-macos-x86_64"
      sha256 "abccb7393b9d128e3e4d840f7bfef8768c8dd67e18d0ca2451818a8a530ac442"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-0421-b9515e8129d8/llmux-linux-aarch64"
      sha256 "0af0be8cb9693f80d5451b7c5fbb86c98eb69584af26f09909f205c3feeaade6"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-16-0421-b9515e8129d8/llmux-linux-x86_64"
      sha256 "022aaac9712f19289aa9a2bfeea5ffa572246cc8fad2056f9d3336104800e0b3"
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
