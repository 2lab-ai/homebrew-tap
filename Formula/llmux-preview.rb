class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.22.0740"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-22-0740-68f27287b3f6/llmux-macos-aarch64"
      sha256 "2f42320df7b259b460239e5ad8daabb1a0e8548d5cb73cc64e4e9646e3799d4c"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-22-0740-68f27287b3f6/llmux-macos-x86_64"
      sha256 "cfdc5bd4a6aaf9ae3ec10be6e802b30cc437d7207f4c5819f2b84d277b61283d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-22-0740-68f27287b3f6/llmux-linux-aarch64"
      sha256 "2bd367b4f5df4568db6d276b06a468ad5b1ee04966f852b5d253386d9168315d"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-22-0740-68f27287b3f6/llmux-linux-x86_64"
      sha256 "c85a3c14994c8f3d0913285c90c1000710e073705556a0dd668a8a6635d0c5b2"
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
