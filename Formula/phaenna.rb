class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.9.2"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.2/phaenna-macos-aarch64"
      sha256 "2d90044153ae991fa8d5e7fa29c19c46b9bbb18a5f5284098e4eccbf064ed500"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.2/phaenna-macos-x86_64"
      sha256 "286332530703fdeb10226818fee8f8666090b87a580a347221fd9ee6f1049813"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.2/phaenna-linux-aarch64"
      sha256 "a1d326b234506cd290bc202fb32c7745a8419bb72ea93d9e94572f79cb200046"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.2/phaenna-linux-x86_64"
      sha256 "f4ece152e3f5faafe3a57d6890bae09b65e9576a9fd30083590458de063963b1"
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
