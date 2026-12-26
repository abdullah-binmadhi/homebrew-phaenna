class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.8.9"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.9/phaenna-macos-aarch64"
      sha256 "ae2734bf4c49248a174ac6bd3b60962e95faca4461ec597a8966d6f5c410cfdd"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.9/phaenna-macos-x86_64"
      sha256 "df00036ee7e8f0626f8083dceb36f550e33fb0ab888d4fea511408008d0c637e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.9/phaenna-linux-aarch64"
      sha256 "a8fd84947f977f090581a14e32a8cdcff94a29ca4acae2e94bac9a8b50d56d54"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.9/phaenna-linux-x86_64"
      sha256 "d4a1449d5926b5419f070dced0ab74ae79dd96df3dd6691a2e56f19292b8f726"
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
