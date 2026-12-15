class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.15.1209"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1209-7be54b9b027a/llmux-macos-aarch64"
      sha256 "f97187891db8c6ca0a020da36870d49fade72e729c5dc4a1f920cc727f79f885"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1209-7be54b9b027a/llmux-macos-x86_64"
      sha256 "7964e73dc10e489634280c1572058f39bb7a82c704c459f45b65f86ada54114d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1209-7be54b9b027a/llmux-linux-aarch64"
      sha256 "903562f06af11aed3eb5d040508ecc3b0ec131bc8bb7acb381ee69132b63dffb"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-15-1209-7be54b9b027a/llmux-linux-x86_64"
      sha256 "cf86c8e46c046d3f9cf44a08e4f4a67abea85f459e507b9416af8a1f7f36629d"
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
