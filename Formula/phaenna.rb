class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.8.8"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.8/phaenna-macos-aarch64"
      sha256 "74d44dc5a177b3b78dedef563ff5b79fd1c2be41dffbd58bbaced40f836f854c"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.8/phaenna-macos-x86_64"
      sha256 "61be4399428ec43403fa08aeffaadb0f18ee3ec33c2b7b0b58796f122bf46797"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.8/phaenna-linux-aarch64"
      sha256 "8877278b6899ac0206b1fc125122d81773f1853985246c18c434609977f68b05"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.8.8/phaenna-linux-x86_64"
      sha256 "eb5d697f913fa6562ec106290f1c2100104dae8e32af015d52daa3b7ac95aefb"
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
