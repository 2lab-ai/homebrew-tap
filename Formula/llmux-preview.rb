class LlmuxPreview < Formula
  desc "Multi-account multi-provider LLM proxy for Claude Code with quota-maximizing scheduling"
  homepage "https://github.com/2lab-ai/llmux"
  version "2026.12.29.0347"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0347-5c68780d9665/llmux-macos-aarch64"
      sha256 "9964a2bd7ba7316ba1766b7c181976ce1825c8cca107933be8a96dec03237186"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0347-5c68780d9665/llmux-macos-x86_64"
      sha256 "8a727661c0c9d430fd21e4336908c18af2c22b98055605c3e2640050bbf22c42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0347-5c68780d9665/llmux-linux-aarch64"
      sha256 "747ca20947c68c24b205598dc2854ee1513a3590fce1c824f93d24949ff0d132"
    end
    on_intel do
      url "https://github.com/2lab-ai/llmux/releases/download/preview-2026-12-29-0347-5c68780d9665/llmux-linux-x86_64"
      sha256 "e37048152cf06a275ec54c7bed0c2cfef306d2fc55f8aa711f96474869a5e1a0"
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
