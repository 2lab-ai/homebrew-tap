class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.25.0724"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0724-f7fa27119575/llmux-macos-aarch64"
      sha256 "984184c5a2343f02e1ffca167c2d06bc8d51127243e172f4160b80921085abfb"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0724-f7fa27119575/llmux-macos-x86_64"
      sha256 "357650348c91a76d363bc640291d2f5d4adc053e560f7c11035abf7dbc88a3ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0724-f7fa27119575/llmux-linux-aarch64"
      sha256 "dd163b41c27bc20981caf6fd85f54bc6e1643cbcb9229922c80a92f67f37d605"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-25-0724-f7fa27119575/llmux-linux-x86_64"
      sha256 "1c28767efa849e43d6ac3ddd09612fcac9c0433800171c948f2b4b73d9cd7ddb"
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
