class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.8.6"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.6/phaenna-macos-aarch64"
      sha256 "02defef82a91db20269958c5f0e7b9181339fd23052d599cf3f0230a037b999e"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.6/phaenna-macos-x86_64"
      sha256 "15827d4b635b2a8d77158bea901daa2ecfabd8957d144df37b5106b2c26a7d87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.6/phaenna-linux-aarch64"
      sha256 "92fcd67d0ab2e8dc4e664fd0899bf26ae8c51915897f474a20421e855fcc28d4"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.6/phaenna-linux-x86_64"
      sha256 "bc6375712e5c9903d9ef38919854d96829b547cad903c9d4b3e430d66d0ca91c"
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
