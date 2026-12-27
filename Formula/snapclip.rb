class Snapclip < Formula
  desc "Copy macOS screenshots to the clipboard, Desktop, and a floating preview"
  homepage "https://github.com/aklkbqx/snapclip"
  version "0.5.1"
  url "https://github.com/aklkbqx/snapclip/releases/download/v0.5.1/snapclip_0.5.1_darwin_universal.tar.gz"
  sha256 "5b924fdf75509ee2aeb7064db4958a0253a02dd5f6da00ab8b0fec95414afa06"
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
    assert_match "0.5.1", shell_output("#{bin}/snapclip version")
  end
end
