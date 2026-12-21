require "etc"

class Zrelay < Formula
  desc "Connect this computer through a paired zRelay phone"
  homepage "https://github.com/2lab-ai/zrelay"
  version "0.3.7"
  license "MIT"

  WSL = OS.linux? && (OS.respond_to?(:wsl?) ? OS.wsl? : /microsoft/i.match?(Etc.uname[:release]))
  CHECKSUMS = {
    "macos-arm64" => "5f98658b63f7bc1a7a6b8301d15685445760e5c896325d245442558f24eaed2a",
    "macos-amd64" => "628ee4f8c8529c9f1e37a765c0de71c2b887f7ac402f8242694fec4cb2ab77db",
    "linux-arm64" => "f2628c06f44cca7f25e3118466272b484cf4311d65523d324ee00cce379183bd",
    "linux-amd64" => "5493f9a7ec2d087b74ce66bd96f387c60756ccdaac491f88a7b3c5f578d6754b",
    "windows-arm64" => "ef7166f4ca5545544e70f4372b70c9e04e05782495090b42b95d5ed42379f5ed",
    "windows-amd64" => "58834c7f9ab4b1e0bde348a8a935ac4a2a0ddd8e914c4fb8128769c72479d410",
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
  url "https://github.com/2lab-ai/zrelay/releases/download/v0.3.7/zRelay-Connect-#{target}.zip"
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
