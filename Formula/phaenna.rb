class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.9.0"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.0/phaenna-macos-aarch64"
      sha256 "8fa1b031bea235d01c21c87ec32333f0309bbab594ec1b3aa3bc7a2626060933"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.0/phaenna-macos-x86_64"
      sha256 "5af947a13b965732a0ea475b727c5df7a0eb92873f47b59fb0618a1fb8658f12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.0/phaenna-linux-aarch64"
      sha256 "2e47f38ba0dae36b756522646ec96ea7ec5ba07b7db4783b57c86311fbcb06bd"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.0/phaenna-linux-x86_64"
      sha256 "7d768eedd178de5a1e342fd08f016b62b470cddf628b2a3a58dcdc51297c0916"
    end
  end

  def install
    binary = if OS.mac?
      Hardware::CPU.arm? ? "phaenna-macos-aarch64" : "phaenna-macos-x86_64"
    else
      Hardware::CPU.arm? ? "phaenna-linux-aarch64" : "phaenna-linux-x86_64"
    end
    bin.install binary => "phaenna"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/phaenna --version")
  end
end
