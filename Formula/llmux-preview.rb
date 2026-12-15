class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.15.1007"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1007-1407c773951d/llmux-macos-aarch64"
      sha256 "f3a6b9e2a07fb3745c91287966877d99cd1d832e98501c5f9c5f693346cfa3b3"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1007-1407c773951d/llmux-macos-x86_64"
      sha256 "1c08c031de7971b23b308ec0eda63ee9f79d9258de040ee0fdfe8248d060b4d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1007-1407c773951d/llmux-linux-aarch64"
      sha256 "24fb23e1a7b7c2f515d37af6e8220d967ce1025123fb3a507e7b51a7925d96ef"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1007-1407c773951d/llmux-linux-x86_64"
      sha256 "57f774fe7d9bc1eca92fa43774b3abc4bf55f5ea7c32825c46d90ded75a045cc"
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
