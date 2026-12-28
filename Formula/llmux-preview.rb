class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.28.2324"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-28-2324-867776f1bb9f/llmux-macos-aarch64"
      sha256 "35fa6c8b98885d7d42aaf6b51e11031ecd62fa1798e55cbb481bd7cc90be9a55"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-28-2324-867776f1bb9f/llmux-macos-x86_64"
      sha256 "fb9a87e123a2411608b80be297e958fbd3941dcacbb033eaac1c93103edf12ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-28-2324-867776f1bb9f/llmux-linux-aarch64"
      sha256 "7082f759f11b1aec5cda632d2e6b21659afc2a99b1aa4ca8ebcae5f440235c1e"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-28-2324-867776f1bb9f/llmux-linux-x86_64"
      sha256 "9d95179670e14d32a1555cfdc27719500cd4e721b68bbcfe22ded1151b33ce0a"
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
