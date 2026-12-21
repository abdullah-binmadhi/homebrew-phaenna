class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.8.5"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.5/phaenna-macos-aarch64"
      sha256 "962dcd189a4c8c6ad14e785ec0af943b36474eb455303efda9bfa0275e1f212d"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.5/phaenna-macos-x86_64"
      sha256 "bfd35c548f7a5d89b3680528fd7590e1aebdcf5b8f4883c3a0aafaae06777d34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.5/phaenna-linux-aarch64"
      sha256 "e8557b4eca4852b63d2c2e6bd7478e6faa5bcde7b0bc96cc423fdb618c893e03"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.5/phaenna-linux-x86_64"
      sha256 "eb3b61b2c5b81169c6afae64b5e1ba40d3480cdcba7c2d7f6e75de713cc469fc"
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
