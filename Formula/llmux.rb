class Llmux < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "0.2.28"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/v0.2.28/llmux-macos-aarch64"
      sha256 "4d36a6cac07628bd6b8324eac0216c00bb0425eee060244e0f2562fb208e3cf1"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/v0.2.28/llmux-macos-x86_64"
      sha256 "8b9c3fd64fc1eb2319e3e68da810640c32b8615af2bad269be1f0c5c3920097f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/v0.2.28/llmux-linux-aarch64"
      sha256 "973e441106f98f8f2755587d0f5cde0d155923f55ed280ff32aab0d9ea6cac23"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/v0.2.28/llmux-linux-x86_64"
      sha256 "d5007e52b406190f2f646b10ce7c3bfb9be9e568e4dbf89d277ec0be1d56c6e7"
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
