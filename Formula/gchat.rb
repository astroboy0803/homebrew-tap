class Gchat < Formula
  desc "Command-line client for the Gemini web app using official Google Chrome"
  homepage "https://github.com/astroboy0803/gchat"
  url "https://github.com/astroboy0803/gchat/releases/download/v0.2.0/gchat-darwin-arm64"
  version "0.2.0"
  sha256 "823cf47ee5cc7588c08934c44acec70b879cb4abcc51c1b95ca5a98b2e9bde23"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "gchat-darwin-arm64" => "gchat"
  end

  def caveats
    <<~EOS
      gchat needs Google Chrome in /Applications. Sign in once with:
        gchat login
    EOS
  end

  test do
    assert_equal "gchat #{version}", shell_output("#{bin}/gchat --version 2>&1").strip
    assert_match "Usage: gchat", shell_output("#{bin}/gchat --help 2>&1")
  end
end
