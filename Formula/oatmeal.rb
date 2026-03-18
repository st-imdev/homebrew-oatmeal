class Oatmeal < Formula
  desc "Local meeting transcription CLI — record, transcribe, and search meetings from your terminal"
  homepage "https://github.com/st-imdev/oatmeal-meeting-notes"
  url "https://github.com/st-imdev/oatmeal-meeting-notes/releases/download/v1.2/oatmeal-1.2-arm64-macos.tar.gz"
  sha256 "1d22da2a1d8c7ad47a4a1aaad067054ccc9f32f5a3ef32c3c61e6279fca180b3"
  version "1.2"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "oatmeal"
  end

  test do
    assert_match "Meeting transcription", shell_output("#{bin}/oatmeal --help")
  end
end
