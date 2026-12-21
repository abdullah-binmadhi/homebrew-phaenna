class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.8.4"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.4/phaenna-macos-aarch64"
      sha256 "9da73408935b5f81073cdd2429c7e35ce6142e9a9611c2fdb6411b22b30d15d5"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.4/phaenna-macos-x86_64"
      sha256 "54375df483d7cb586a5b58ceaf86b9025fc24a14abaefbc800a5de28a73721f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.4/phaenna-linux-aarch64"
      sha256 "f39aa27bdb1c796aca30c80888859363cac30d3d2fc9456bd136ed961480f85b"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.4/phaenna-linux-x86_64"
      sha256 "794e69a4289ca1769a953b0a1e24c5eeae67c056f4c537e8615393bf3874822d"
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
