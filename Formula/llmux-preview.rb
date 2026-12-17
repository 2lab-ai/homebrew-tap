class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.17.0330"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0330-c4aacdaf49bd/llmux-macos-aarch64"
      sha256 "00663b11f95dfde88581c85c18d45d41e8b303f7f6bdf6a84fa16f39a2f24590"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0330-c4aacdaf49bd/llmux-macos-x86_64"
      sha256 "bc567c6a0d838791459379c4725e816da968209a92215d2815704ec0f917bae3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0330-c4aacdaf49bd/llmux-linux-aarch64"
      sha256 "cc77eaf917697e4189750a5caeed09f30207b7106250e5a4b9283ba59075e5a5"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-17-0330-c4aacdaf49bd/llmux-linux-x86_64"
      sha256 "cab122afcd7b82b3efb1bceee678013aae53a1809369a40c7a9b49ae8aa98ff4"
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
