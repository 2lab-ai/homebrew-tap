require "etc"

class Zrelay < Formula
  desc "Connect this computer through a paired zRelay phone"
  homepage "https://github.com/2lab-ai/zrelay"
  version "1.4.0"
  license "MIT"

  WSL = OS.linux? && (OS.respond_to?(:wsl?) ? OS.wsl? : /microsoft/i.match?(Etc.uname[:release]))
  CHECKSUMS = {
    "macos-arm64" => "d00b83d6543f4157ac2d94939bb58ecf0ed838ccf4188c5a20cd2ed9fdedc405",
    "macos-amd64" => "e0c45956e63e72ef2ecf7e5d6733a16b4bdf1b8cba4b0475e8487870f5aae65b",
    "linux-arm64" => "58171583a12677cb916683bec248ffd031f61dda4f6838aac7e3ef8576000938",
    "linux-amd64" => "24f1a90adef976244400a6806791c5187d7362712519bc78b0d3597855d01c23",
    "windows-arm64" => "37e5d15d7c9769fdf219094620e7293e14c033d4f1fd15fb8ff6a5aba108ca12",
    "windows-amd64" => "a79eccb21f9b4e6515c005f629f2ed26aec218235d3fce4c12ce2bb4af120ebc",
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
  url "https://github.com/2lab-ai/zrelay/releases/download/v1.4.0/zRelay-Connect-#{target}.zip"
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
