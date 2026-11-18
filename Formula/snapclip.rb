class Snapclip < Formula
  desc "Copy macOS screenshots to the clipboard, Desktop, and a floating preview"
  homepage "https://github.com/aklkbqx/snapclip"
  version "0.2.0"
  url "https://github.com/aklkbqx/snapclip/releases/download/v0.2.0/snapclip_0.2.0_darwin_universal.tar.gz"
  sha256 "fb30759a3c331c6fa0707b36e8afab7f9f191eb09ceb9509dc312ce0037be70e"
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
    assert_match "0.2.0", shell_output("#{bin}/snapclip version")
  end
end
