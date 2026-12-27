class Phaenna < Formula
  desc "High-definition terminal YouTube & YouTube Music client with mpv playback"
  homepage "https://github.com/abdullah-binmadhi/Phaenna"
  version "2.9.1"
  license "MIT"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "mpv"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.1/phaenna-macos-aarch64"
      sha256 "a0896f748a179c55790ee75af4bf36ea02f7ddef077afcb22fce089f6b9691fe"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.1/phaenna-macos-x86_64"
      sha256 "33e2f42f31a60af871234d41181bb91e8111aea3043d109e1d57024f3a3a38e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.1/phaenna-linux-aarch64"
      sha256 "22b7a0733c64170e2548efbb3f1bc6e7d92ce3ed34a098f2ee8ce92e04bf94ff"
    end
    on_intel do
      url "https://github.com/abdullah-binmadhi/Phaenna/releases/download/v2.9.1/phaenna-linux-x86_64"
      sha256 "75136101fe3ad190e7c031468d9318a550bc0ef282a1a0419c50bf6a4bfe94d0"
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
