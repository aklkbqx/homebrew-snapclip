class Snapclip < Formula
  desc "Copy macOS screenshots to the clipboard, Desktop, and a floating preview"
  homepage "https://github.com/aklkbqx/snapclip"
  version "0.1.0"
  url "https://github.com/aklkbqx/snapclip/releases/download/v0.1.0/snapclip_0.1.0_darwin_universal.tar.gz"
  sha256 "3591bae2e6fb5742a53bce5b0253f08a873a613f89623541b6d09d19a1958fa5"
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
    assert_match "0.1.0", shell_output("#{bin}/snapclip version")
  end
end
