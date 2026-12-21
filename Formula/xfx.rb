class Xfx < Formula
  desc "Rust port of the fx agentic coding CLI"
  homepage "https://github.com/2lab-ai/xfx"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/v0.3.0/xfx-aarch64-apple-darwin.tar.gz"
      sha256 "f9a61b2899ed0d98031328b81ac387d45885dc5afe559c525330acdf0fd9820b"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/v0.3.0/xfx-x86_64-apple-darwin.tar.gz"
      sha256 "cd92db08597578eb3956be443b9661f236d76d742e18f4f650404902f9f5f758"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/v0.3.0/xfx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "beb9b710d50035f7aac9cf8b2c8578389d8dc4e15e311194e35c523bbf2a0989"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/v0.3.0/xfx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fec87cdbbc3b73bdb95bbb46e43b67cec8d4f16ed1ed13fa81272fc47f44a0cf"
    end
  end

  link_overwrite "bin/xfx"

  def install
    # Each stable archive extracts to xfx-<rust-target>/ alongside its LICENSE,
    # NOTICE and docs; only the executable is installed.
    bin.install Dir["**/xfx"].first => "xfx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfx --version")

    # The Cargo version is identical on every channel, so it cannot prove this
    # is the stable build. `status --json` carries the compile-time build
    # identity, which is what the release channel promises.
    status = JSON.parse(shell_output("#{bin}/xfx status --json"))
    assert_equal "release", status["build_channel"]
  end
end
