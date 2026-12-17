class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.17.0155"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0155-5e99ef637db4/llmux-macos-aarch64"
      sha256 "80001eb2abe4f3a95ca9c5800ef93428ec2a21555fba1c1422d47a0a280a3539"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0155-5e99ef637db4/llmux-macos-x86_64"
      sha256 "a1c1d2cc69dd4bbe5fbd7052001f0f100ea9ef5420bd6c3b1fce200b4cc64f29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0155-5e99ef637db4/llmux-linux-aarch64"
      sha256 "1a2138631139135bb2ea61541afb886911cdc326f1b4730a7ecd345803c36d60"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0155-5e99ef637db4/llmux-linux-x86_64"
      sha256 "d6eb4b7d9bd8bb5014e38e33fab86c3957b74114c6e92430cc47336bc10babf0"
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
