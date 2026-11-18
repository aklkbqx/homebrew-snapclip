class Snapclip < Formula
  desc "Copy macOS screenshots to the clipboard, Desktop, and a floating preview"
  homepage "https://github.com/aklkbqx/snapclip"
  version "0.3.0"
  url "https://github.com/aklkbqx/snapclip/releases/download/v0.3.0/snapclip_0.3.0_darwin_universal.tar.gz"
  sha256 "2ffa432bacae8348c08916ae89306b07adeed2301d0a6ac5934f9f9ebba47c8d"
  license "MIT"

  depends_on macos: :sonoma

  def install
    bin.install "snapclip"
  end

  def caveats
    <<~EOS
      Configure macOS screencapture staging and start the LaunchAgent:
        snapclip install
    EOS
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/snapclip version")
  end
end
