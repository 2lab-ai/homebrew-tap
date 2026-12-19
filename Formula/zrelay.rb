require "etc"

class Zrelay < Formula
  desc "Connect this computer through a paired zRelay phone"
  homepage "https://github.com/2lab-ai/zrelay"
  version "0.3.1"
  license "MIT"

  WSL = OS.linux? && (OS.respond_to?(:wsl?) ? OS.wsl? : /microsoft/i.match?(Etc.uname[:release]))
  CHECKSUMS = {
    "macos-arm64" => "12f29ba87026155e9e099a3edf32a008eefea72739c1c9787c97af802875b5cf",
    "macos-amd64" => "4b8a7e310fd3c068e561390c991bb2069208b7bd76b09c63baf6f53be0795089",
    "linux-arm64" => "a440adb78112b8ae255ced2ec8985534b27a934426de2e1bf379668b1a3220e0",
    "linux-amd64" => "34f5d4e5deb69db40bc86413e06f60d435161df85e6e07304a84233131dbe04d",
    "windows-arm64" => "cbbccb6af4c272bab491a8b444e631854c8b836c061ce10db4943ed8dd5a54b0",
    "windows-amd64" => "eb23706d5d27d8d3e88ba5f7f6b797c328014c281e8b78bd65118db11677513a",
  }.freeze
  platform = if OS.mac?
    "macos"
  elsif WSL
    "windows"
  else
    "linux"
  end
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"
  target = "#{platform}-#{arch}"
  url "https://github.com/2lab-ai/zrelay/releases/download/v0.3.1/zRelay-Connect-#{target}.zip"
  sha256 CHECKSUMS.fetch(target)

  def install
    if OS.mac?
      libexec.install "zRelay.app"
      bin.install_symlink libexec/"zRelay.app/Contents/Resources/zRelay-Connect" => "zrelay-connect"
      (bin/"zrelay").write <<~SH
        #!/bin/sh
        if [ "$1" = --self-test ]; then
          exec "#{opt_libexec}/zRelay.app/Contents/MacOS/zRelay" --self-test
        fi
        exec /usr/bin/open "#{opt_libexec}/zRelay.app"
      SH
    elsif WSL
      libexec.install "zRelay.exe", "zRelay-Connect.exe", "wintun.dll", "WINTUN-LICENSE.txt"
      %w[zRelay.exe zRelay-Connect.exe].each { |file| chmod 0755, libexec/file }
      { "zrelay" => "zRelay.exe", "zrelay-connect" => "zRelay-Connect.exe" }.each do |cmd, exe|
        (bin/cmd).write <<~SH
          #!/bin/sh
          exec "#{opt_libexec}/#{exe}" "$@"
        SH
      end
    else
      libexec.install "zrelay", "zRelay-Connect", "zrelay.svg"
      bin.install_symlink libexec/"zrelay", libexec/"zRelay-Connect" => "zrelay-connect"
      (share/"applications").install "zrelay.desktop"
      (share/"icons/hicolor/scalable/apps").install_symlink libexec/"zrelay.svg"
    end
    chmod 0755, bin/"zrelay" unless OS.linux? && !WSL
    chmod 0755, bin/"zrelay-connect" if WSL
    doc.install "GO-LICENSE.txt", "CONNECT.md"
  end

  def caveats
    if OS.mac?
      "Run zrelay to open the menu bar app."
    elsif WSL
      "Run zrelay from WSL 2 with Windows executable interoperability enabled."
    else
      "Run zrelay in a desktop session with GTK 3 installed (libgtk-3-0 or libgtk-3-0t64 on Debian/Ubuntu)."
    end
  end

  test do
    assert_predicate bin/"zrelay-connect", :executable?
    assert_predicate bin/"zrelay", :executable?
    if OS.mac?
      # AppKit needs a GUI session. CI runs the menu self-test after brew test.
      assert_predicate libexec/"zRelay.app/Contents/MacOS/zRelay", :executable?
      assert_match "-mac-primary", shell_output("#{bin}/zrelay-connect -h 2>&1")
    elsif !WSL && ENV["DISPLAY"].to_s.empty? && ENV["WAYLAND_DISPLAY"].to_s.empty?
      system bin/"zrelay", "--check-installation"
    else
      system bin/"zrelay", "--self-test"
    end
  end
end
