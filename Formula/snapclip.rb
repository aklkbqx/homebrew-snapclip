class Snapclip < Formula
  desc "Copy macOS screenshots to the clipboard, Desktop, and a floating preview"
  homepage "https://github.com/aklkbqx/snapclip"
  version "0.5.0"
  url "https://github.com/aklkbqx/snapclip/releases/download/v0.5.0/snapclip_0.5.0_darwin_universal.tar.gz"
  sha256 "e14de5d3d5397525fbad707d4fdfff60f442a4afc7eef9b949f1246274c992a4"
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
    assert_match "0.5.0", shell_output("#{bin}/snapclip version")
  end
end
