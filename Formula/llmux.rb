class Llmux < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "0.2.29"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/v0.2.29/llmux-macos-aarch64"
      sha256 "b5538e57f5b8b2d027a6866185da9ec89ef23804375c0ea8e7ed2e35ecaf87cd"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/v0.2.29/llmux-macos-x86_64"
      sha256 "83fafd4d4e6400b504664dd3f55f60e110315281445a11d678b76f888a449c3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/v0.2.29/llmux-linux-aarch64"
      sha256 "e7c5d715c8f3ef91bfe50f9d009cef7c1e299c28119404eeac0dbd9969379aa9"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/v0.2.29/llmux-linux-x86_64"
      sha256 "18f2ec7c95527681ac084926b6e1b09a4eabf4765986bd9c664d4f6deaf977f0"
    end
  end

  link_overwrite "bin/llmux"

  def install
    bin.install Dir["llmux-*"].first => "llmux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/llmux --version")
  end
end
