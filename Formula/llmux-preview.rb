class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.29.0245"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0245-bfd6de42e365/llmux-macos-aarch64"
      sha256 "b60c2d6008addf68a760f2e177d8990a573e30248000f817dbf92d080e275619"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0245-bfd6de42e365/llmux-macos-x86_64"
      sha256 "7ae59f041ac7f031e5431a96dc6292c1a866b9355824391b3811162b521ea0b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0245-bfd6de42e365/llmux-linux-aarch64"
      sha256 "2b87c1f73b50f48fcdfc625ddcea0467faef88435ece3d6a74d1218377a93418"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0245-bfd6de42e365/llmux-linux-x86_64"
      sha256 "5ba45ab95caff9f96f878feee3730f04a89df17a05215188e2023f555bb4bd57"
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
