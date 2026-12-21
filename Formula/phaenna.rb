class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.8.3"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.3/phaenna-macos-aarch64"
      sha256 "5ebbca7356a61b08906ae6977ebc21779471dd7160d0d428c6c55b9e9aed15d6"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.3/phaenna-macos-x86_64"
      sha256 "598e1d983b98911a0ed4c5bda133ca2e056098a13393e8d2722270d04712a1c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.3/phaenna-linux-aarch64"
      sha256 "a931ef5cf7ed10c03ee4ec042ed30de213a9095c0757f1d22f481f513d63fcd4"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.3/phaenna-linux-x86_64"
      sha256 "d8a6e707f14dd31b4e66f5b17f08f6187ae05a5c8376a0e9a9fd9579a4fe02fa"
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
