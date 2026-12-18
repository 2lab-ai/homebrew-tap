class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.18.0848"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0848-8270e0e65610/llmux-macos-aarch64"
      sha256 "d6e699c3a64f05ccfaaa285f90dab36a03fc03f05b44d70059f1ccef8c1446c3"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0848-8270e0e65610/llmux-macos-x86_64"
      sha256 "da2b2217c6c183849e5c1eca1f2d5f8f03efff7afe62efaaf357a3b195721a04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0848-8270e0e65610/llmux-linux-aarch64"
      sha256 "991aeaba1e1d8748ed8261b5ac7f9a597dc97a52683aaa42687092af2be9955a"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0848-8270e0e65610/llmux-linux-x86_64"
      sha256 "5d2b3e8d32db0534f7f391f993c9ce5f2d6a08363ce1da74b1d6d691a43a3ce7"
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
