require "etc"

class Zrelay < Formula
  desc "Connect this computer through a paired zRelay phone"
  homepage "https://github.com/2lab-ai/zrelay"
  version "1.0.1"
  license "MIT"

  WSL = OS.linux? && (OS.respond_to?(:wsl?) ? OS.wsl? : /microsoft/i.match?(Etc.uname[:release]))
  CHECKSUMS = {
    "macos-arm64" => "09c3b11eb90b85c8ccd250b8eb7d1c822a392a403d003c44a91090f994b322f9",
    "macos-amd64" => "14b8279ae727542fd814bf160860d396daaf56336471f4573ffccbce266f5e99",
    "linux-arm64" => "fac39c2e42598e9bb57ffdb5ce19b0044c8d4c9f12a2bcce120326742fe5051f",
    "linux-amd64" => "ddc2d3b4c5f9554bdc2ed671d7e85d63714abfb66e141446daae82dd91f01334",
    "windows-arm64" => "7e0c2c62115d2816e915378f91b6ebf13ea5062c99e3dc13918270eb4843b66c",
    "windows-amd64" => "b4d3cf1044dad626d073a9e22417d30e3eb5cf48522634ee7ae411397d5d37bf",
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
  url "https://github.com/2lab-ai/zrelay/releases/download/v1.0.1/zRelay-Connect-#{target}.zip"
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
