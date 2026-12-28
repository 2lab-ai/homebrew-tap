class Xfx < Formula
  desc "Rust port of the fx agentic coding CLI"
  homepage "https://github.com/2lab-ai/xfx"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/v1.0.0/xfx-aarch64-apple-darwin.tar.gz"
      sha256 "45dfeb02d4a201eb21ee4b1b17cbec7ecf8b6c053cf7d882a3fdffba2bc82917"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/v1.0.0/xfx-x86_64-apple-darwin.tar.gz"
      sha256 "ae1a60e7fd4cf316625916a4cbc49432d9aef910f6746cf4489fd6787e39d0b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/xfx/releases/download/v1.0.0/xfx-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d1b9d46bd5599f2e826a0b35ffba0de7c3ffc2a99018913d3a8cdb2457de8c20"
    end
    on_intel do
      url "https://github.com/2lab-ai/xfx/releases/download/v1.0.0/xfx-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "535f7d326a72d36e5353f1842ea32f33140d8fd95f3203c7070b5d4f7449518d"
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
