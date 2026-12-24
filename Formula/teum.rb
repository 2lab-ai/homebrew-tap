# frozen_string_literal: true

# Teum desktop journal for macOS and Linux.
class Teum < Formula
  desc "Offline-first journal with voice notes, a year view and encrypted GitHub backups"
  homepage "https://github.com/2lab-ai/Teum"
  version "1.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/Teum/releases/download/v1.0.4/Teum-macos-arm64.zip"
      sha256 "2161f43a8d349f8829b79203095502f87ca240cd643db7d04c3abff30cb5e99f"
    end
    on_intel do
      disable! date: "2026-12-21", because: "Teum 1.0.4 publishes an Apple Silicon macOS build only"
    end
  end

  on_linux do
    on_arm do
      disable! date: "2026-12-21", because: "Teum 1.0.4 publishes an x86-64 Linux build only"
    end
    on_intel do
      url "https://github.com/2lab-ai/Teum/releases/download/v1.0.4/Teum-linux-x86_64.tar.gz"
      sha256 "6c38a837abc5103423c4124ef39146dba0400a264d45d3dfb1f7d05166e84791"
    end
  end

  def install
    if OS.mac?
      prefix.install "Teum.app"
      (bin / "teum").write <<~SH
        #!/bin/bash
        exec /usr/bin/open -a "#{prefix}/Teum.app" "$@"
      SH
      chmod 0755, bin / "teum"
    else
      (prefix / "linux").install Dir["Teum-linux-x86_64/*"]
      bin.install_symlink prefix / "linux/Teum" => "teum"
    end
  end

  def caveats
    if OS.mac?
      <<~EOS
        Teum.app is installed inside the Homebrew keg.
        Launch it with:
          teum

        The macOS package is ad hoc signed and is not notarized.
      EOS
    else
      <<~EOS
        Teum is installed as a GTK/WebKit desktop app.
        Run it with:
          teum

        Linux dependencies are documented in:
          #{prefix}/linux/README.md
      EOS
    end
  end

  test do
    if OS.mac?
      assert_predicate prefix / "Teum.app/Contents/MacOS/Teum", :executable?
      assert_predicate prefix / "Teum.app/Contents/Resources/ui/index.html", :file?
      system "codesign", "--verify", "--deep", "--strict", prefix / "Teum.app"
      assert_predicate bin / "teum", :executable?
    else
      assert_predicate prefix / "linux/Teum", :executable?
      assert_predicate prefix / "linux/teum-engine", :executable?
      assert_predicate prefix / "linux/ui/index.html", :file?
      assert_predicate bin / "teum", :symlink?
    end
  end
end
