class Oatmeal < Formula
  desc "Local meeting transcription CLI — record, transcribe, and search meetings from your terminal"
  homepage "https://github.com/st-imdev/oatmeal-meeting-notes"
  url "https://github.com/st-imdev/oatmeal-meeting-notes/releases/download/v0.1.0/oatmeal-0.1.0-arm64-macos.tar.gz"
  sha256 "871254fee8ca14572425916896be5cff32b74b3a56d04b3c2fa1074a4aad674a"
  version "0.1.0"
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
