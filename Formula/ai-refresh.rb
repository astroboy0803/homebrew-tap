class AiRefresh < Formula
  desc "Inspect and safely refresh AI CLI sessions in tmux and iTerm2"
  homepage "https://github.com/astroboy0803/ai-refresh"
  url "https://github.com/astroboy0803/ai-refresh.git",
      revision: "8fba35ec3ab9615fe42b352d53696c136b5c2c16"
  version "0.1.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--bin", "ai-refresh", "--path", ".", "--root", prefix
  end

  test do
    assert_equal "ai-refresh #{version}", shell_output("#{bin}/ai-refresh --version").strip
    assert_match "Usage: ai-refresh", shell_output("#{bin}/ai-refresh --help")
  end
end
