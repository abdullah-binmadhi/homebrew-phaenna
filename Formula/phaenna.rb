class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.8.1"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.1/phaenna-macos-aarch64"
      sha256 "07e837d3689b0e7c9be8165b9e4a2f56115506bce5be1793d3f1faace431513e"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.1/phaenna-macos-x86_64"
      sha256 "05ebbcaea4b7f05c1a20275e232bdceaac1102112d2b7dff7d9e43eb5b3842ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.1/phaenna-linux-aarch64"
      sha256 "f6c8136d01b5b60f63e329e467e9133206d7ce98a24b828848552a1e38852590"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.1/phaenna-linux-x86_64"
      sha256 "18eb7898330d85faa96a53804156e1150e6f32403c3b776628556e76d60ca766"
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
