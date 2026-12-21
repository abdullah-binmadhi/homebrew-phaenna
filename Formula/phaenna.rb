class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.8.2"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.2/phaenna-macos-aarch64"
      sha256 "aae23fd6fd77128cdbfca86e7eae04e52e68ea25c0a391f36f2c4fe6c29b85dc"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.2/phaenna-macos-x86_64"
      sha256 "895109c7d9e265044fc070d0fe7ef6561200211dd4a9d8d8f4d2f1a716311035"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.2/phaenna-linux-aarch64"
      sha256 "b4ae0a42621f5795c7feff5697100dc30fb6116b60d3c015f7b365d3f8520186"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.2/phaenna-linux-x86_64"
      sha256 "18047f762d223bb5703179c14c4660751a9ead44fd9915f78efb18be768c25e2"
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
