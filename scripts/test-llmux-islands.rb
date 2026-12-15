# Run with brew ruby scripts/test-llmux-islands.rb. No live tap or downloads needed.
require "cask/cask"
require "digest"
require "open3"
require "tmpdir"

def render(dir, tag, error: nil)
  path = [File.dirname(RbConfig.ruby), ENV.fetch("PATH")].join(File::PATH_SEPARATOR)
  output, status = Open3.capture2e({ "PATH" => path }, "python3", "#{__dir__}/render-llmux-islands.py",
                                  "--tag", tag, "--assets", dir.to_s, "--output-dir", dir.to_s)
  if error
    raise "expected rejection for #{error}, got #{output}" if status.success? || !output.include?(error)
  elsif !status.success?
    raise output
  end
end

# Homebrew rolls back an upgrade by running preflight again on the restored
# Caskroom, including the existing daemon link and the edited desktop file.
def check_rollback(steps, suffix)
  Dir.mktmpdir do |tmp|
    dir = Pathname(tmp)
    desktop = dir/"io.twolab.LlmuxIslands.desktop"
    desktop.write("[Desktop Entry]\nName=llmux Islands\nExec=llmux-islands-linux\nIcon=io.twolab.LlmuxIslands\n")
    runner = Homebrew::InstallSteps::Runner.new(context: Struct.new(:staged_path).new(dir))
    runner.run(steps)
    installed = desktop.read
    raise "wrong desktop command" unless installed.include?(%Q(Exec="#{HOMEBREW_PREFIX}/bin/llmux-islands-linux"))
    raise "wrong desktop icon" unless installed.include?("Icon=#{dir}/io.twolab.LlmuxIslands.svg")
    runner.run(steps)
    raise "rollback changed desktop entry" unless desktop.read == installed
    raise "rollback lost the sibling" unless (dir/"llmux").readlink == HOMEBREW_PREFIX/"opt/llmux#{suffix}/bin/llmux"
  end
end

[
  ["v0.3.0", "0.3.0", "", "-preview"],
  ["preview-2026-12-15-0849-123456abcdef", "2026.12.15.0849", "-preview", ""],
].each do |tag, version, suffix, other|
  Dir.mktmpdir do |tmp|
    dir = Pathname(tmp)
    mac = "LlmuxIslands-#{version}.zip"
    linux = { arm: "llmux-islands-linux-aarch64.tar.gz", intel: "llmux-islands-linux-x86_64.tar.gz" }
    sums = [mac, *linux.values].map do |name|
      (dir/name).write("fixture #{tag} #{name}")
      "#{Digest::SHA256.file(dir/name).hexdigest}  #{name}\n"
    end
    manifest = dir/"SHA256SUMS"
    manifest.write(sums.join)
    render(dir, tag)
    caskfile = dir/"llmux-islands#{suffix}.rb"
    content = caskfile.read
    [:sequoia, :linux].product([:arm, :intel]).each do |os, arch|
      Homebrew::SimulateSystem.with(os: os, arch: arch) do
        cask = Cask::CaskLoader::FromContentLoader.new(content).load(config: nil)
        asset = os == :linux ? linux.fetch(arch) : mac
        raise "wrong channel" unless cask.token == "llmux-islands#{suffix}" && cask.version.to_s == version
        raise "wrong URL" unless cask.url.to_s == "https://github.com/2lab-ai/llmux/releases/download/#{tag}/#{asset}"
        raise "wrong checksum" unless cask.sha256.to_s == Digest::SHA256.file(dir/asset).hexdigest
        raise "wrong CLI" unless cask.depends_on.formula == ["2lab-ai/tap/llmux#{suffix}"]
        raise "missing conflict" unless cask.conflicts_with[:cask].include?("llmux-islands#{other}")

        artifacts = cask.artifacts.to_h { |artifact| [artifact.class.dsl_key, artifact] }
        if os == :linux
          raise "wrong Linux artifacts" unless artifacts.keys.sort == [:artifact, :binary, :preflight_steps]
          raise "wrong binary" unless artifacts[:binary].target == HOMEBREW_PREFIX/"bin/llmux-islands-linux"
          raise "wrong desktop entry" unless artifacts[:artifact].target.to_s.end_with?("/io.twolab.LlmuxIslands.homebrew.desktop")
          check_rollback(artifacts[:preflight_steps].steps, suffix)
        else
          raise "wrong macOS artifacts" unless artifacts.keys.sort == [:app, :postflight_steps, :uninstall, :zap]
          raise "wrong app" unless artifacts[:app].source.basename.to_s == "LlmuxIslands.app"
        end
        puts "ok #{cask.token} #{os} #{arch} #{asset}"
      end
    end

    manifest.write(sums.join + sums.last)
    render(dir, tag, error: "SHA256SUMS")
    manifest.write(sums.join)
    (dir/linux[:arm]).write("different bytes")
    render(dir, tag, error: "SHA256SUMS")
    (dir/linux[:arm]).delete
    render(dir, tag, error: "missing or empty archive")
    render(dir, "#{tag}/extra", error: "invalid llmux release tag")
    raise "failed render changed cask" unless caskfile.read == content
    puts "ok #{tag} rejects partial, corrupt, duplicate and malformed input"
  end
end
