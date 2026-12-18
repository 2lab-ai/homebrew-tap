class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.18.0459"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0459-5b2ce80b5a53/llmux-macos-aarch64"
      sha256 "db70775fee19f57502355900396dc38dc9764742704d17252c74f4560110a79c"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0459-5b2ce80b5a53/llmux-macos-x86_64"
      sha256 "bb0fc67906dc2e2f4dc97decfe8dd76b27c7f96587341ff81f24a992a0c15d67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0459-5b2ce80b5a53/llmux-linux-aarch64"
      sha256 "fae6f1220cc6a1625d31a5a1f41fff77e794daec009cf315574276ea87649be0"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-18-0459-5b2ce80b5a53/llmux-linux-x86_64"
      sha256 "bb304692142444d71d3f408637d732d899b9de2f8d1f67d35f71a3c08e1460e4"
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
