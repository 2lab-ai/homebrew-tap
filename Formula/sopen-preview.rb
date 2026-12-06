class SopenPreview < Formula
  desc "Opens a file or folder on another machine as if it were local (preview channel)"
  homepage "https://github.com/2lab-ai/sopen"
  version "2026.12.06.1220"
  license "MIT"

  # `sopen cut` and the media window run ffmpeg/ffprobe at runtime.
  depends_on "ffmpeg"

  # `sopen stems` (voice / music separation) loads this model at run time from pkgshare and
  # checks its SHA-256; it is not one of sopen's release assets. UVR-MDX-NET-Voc_FT from
  # Ultimate Vocal Remover (Anjok07 & aufr33, MIT), converted to ONNX by k2-fsa/sherpa-onnx.
  resource "stems-model" do
    url "https://github.com/k2-fsa/sherpa-onnx/releases/download/source-separation-models/UVR-MDX-NET-Voc_FT.onnx"
    sha256 "e411182ce2c53541fefdcc99a8f46f2fe03978eb22038b9497c1d9d95a00fad4"
  end

  # The licences of what the binary links statically (sherpa-onnx, ONNX Runtime, …) and of the
  # model, installed with it.
  resource "third-party-notices" do
    url "https://github.com/2lab-ai/sopen/releases/download/preview-2026-12-06-1220-cbbdbe23a77a/THIRD-PARTY-NOTICES"
    sha256 "dbb16d2825c38722e98a9f39ce55613a9fea1fdbc96e7c5009379bdbde868b80"
  end

  on_macos do
    on_arm do
      url "https://github.com/2lab-ai/sopen/releases/download/preview-2026-12-06-1220-cbbdbe23a77a/sopen-macos-aarch64"
      sha256 "b1f118f65cb73582eb22a4cd458732295543dcb56aca718e1e3241e97774f6e3"
    end
    on_intel do
      url "https://github.com/2lab-ai/sopen/releases/download/preview-2026-12-06-1220-cbbdbe23a77a/sopen-macos-x86_64"
      sha256 "ce0fc1b3a10a2625ec26ebb103a10bf30fe3a1f346900383ef041d24af8b4e63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/2lab-ai/sopen/releases/download/preview-2026-12-06-1220-cbbdbe23a77a/sopen-linux-aarch64"
      sha256 "e5ed0d1fec2e880da7be37943215c65ab9387181087b55e5f2b918a956fb1f5a"
    end
    on_intel do
      url "https://github.com/2lab-ai/sopen/releases/download/preview-2026-12-06-1220-cbbdbe23a77a/sopen-linux-x86_64"
      sha256 "05524fe8e98d5eacf95053cc7d8b1168b3f2195fb66f2eb2f150c599c674440b"
    end
  end

  link_overwrite "bin/sopen"

  def install
    bin.install Dir["sopen-*"].first => "sopen"
    resource("stems-model").stage { pkgshare.install Dir["*"].first => "UVR-MDX-NET-Voc_FT.onnx" }
    resource("third-party-notices").stage { prefix.install Dir["*"].first => "THIRD-PARTY-NOTICES" }
  end

  test do
    assert_match "preview", shell_output("#{bin}/sopen --version")
    # `sopen stems` finds the model where install put it, with nothing pointing at it.
    ENV.delete "SOPEN_STEMS_MODEL"
    ENV["SOPEN_FFMPEG"] = Formula["ffmpeg"].opt_bin/"ffmpeg"
    ENV["SOPEN_FFPROBE"] = Formula["ffmpeg"].opt_bin/"ffprobe"
    ENV["SOPEN_CACHE_DIR"] = testpath/"cache"
    ENV["SOPEN_STATE_DIR"] = testpath/"state"
    system Formula["ffmpeg"].opt_bin/"ffmpeg", "-loglevel", "error", "-f", "lavfi",
           "-i", "sine=frequency=440:duration=2", testpath/"tone.wav"
    system bin/"sopen", "stems", testpath/"tone.wav"
    assert_path_exists testpath/"tone.voice.wav"
    assert_path_exists testpath/"tone.music.wav"
  end
end
