class Rcjob < Formula
  desc "Keep a list of rclone sync jobs and run them all with one command"
  homepage "https://github.com/astroboy0803/rcjob"
  url "https://github.com/astroboy0803/rcjob/releases/download/v0.1.0/rcjob-darwin-arm64"
  version "0.1.0"
  sha256 "cf33e45dce060b5c3ee32a2ee21ce4ef6a68929de8a40aa8184db738f5d1622a"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "rclone"

  def install
    bin.install "rcjob-darwin-arm64" => "rcjob"
  end

  test do
    assert_equal "rcjob #{version}", shell_output("#{bin}/rcjob --version").strip
    assert_match "Usage: rcjob", shell_output("#{bin}/rcjob --help")
    ENV["RCJOB_CONFIG"] = testpath/"config.json"
    assert_match "No jobs yet", shell_output("#{bin}/rcjob list")
  end
end
