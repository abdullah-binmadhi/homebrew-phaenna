class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.8.7"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.7/phaenna-macos-aarch64"
      sha256 "4a9df36fe75c2437a73cd48f5ce0483ddbfbd6c7fdbc8a9dbeef33a9ea4469ef"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.7/phaenna-macos-x86_64"
      sha256 "4fb395041929eb0f6a6aca1f2d31342da08df0648b17d0753e7976b2b8d57b37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.7/phaenna-linux-aarch64"
      sha256 "2367b0bc2bef4deed98d8577075bf53d95efc0082ffda423f36311957f55751e"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.7/phaenna-linux-x86_64"
      sha256 "4b8301422699e649a8a7d1fb5dc0e170dac0c63e0386e7fbc9e1d51dace50ced"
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
