class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.18.0325"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0325-6bdcf01eb08d/llmux-macos-aarch64"
      sha256 "2c3cceff59cb1d28c61ff31c9bc9d625a54fd16177400dc2c43a9947170395e4"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0325-6bdcf01eb08d/llmux-macos-x86_64"
      sha256 "d1eb6cd74c5aca5fe43103dda19da404784b0025cf625a5ceb9db0d0e7154a6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0325-6bdcf01eb08d/llmux-linux-aarch64"
      sha256 "89ca14021e8b02a234584676316e551cf73df1c7df9208f99befeba89873aa54"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0325-6bdcf01eb08d/llmux-linux-x86_64"
      sha256 "5002ee5fa5aa5a2c03f5bdea1268ec5201a7bc6a3f32d1365677030b244b709c"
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
