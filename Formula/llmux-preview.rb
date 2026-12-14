class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.14.0226"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0226-2f97cb3fcb3d/llmux-macos-aarch64"
      sha256 "2652bd2d6bc648bd5f50c9d42b4d87bb8c640f9769e7b38b2e42a40bb3397d40"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0226-2f97cb3fcb3d/llmux-macos-x86_64"
      sha256 "a4587f5935d7cc2335e57aa48b6865c1fb1dc5b5fc1d1d092b9e87e2b4a2e1e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0226-2f97cb3fcb3d/llmux-linux-aarch64"
      sha256 "8cc80792d4e4c7937bec4d56838e1d6f85ade5d544065e0a6a1900123542fc0f"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-14-0226-2f97cb3fcb3d/llmux-linux-x86_64"
      sha256 "fd74f59a2b9d879e0de9d02947ce788178da452b886b2f5c73ecb7f32b765f83"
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
