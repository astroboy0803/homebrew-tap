class AiRefresh < Formula
  desc "Inspect and safely refresh AI CLI sessions in tmux and iTerm2"
  homepage "https://github.com/astroboy0803/ai-refresh"
  url "https://github.com/astroboy0803/ai-refresh.git",
      revision: "ba0189d905ad73c2ecaa5673e835978c34bd1c51"
  version "0.2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--bin", "ai-refresh", "--path", ".", "--root", prefix
  end

  test do
    assert_equal "ai-refresh #{version}", shell_output("#{bin}/ai-refresh --version").strip
    assert_match "Usage: ai-refresh", shell_output("#{bin}/ai-refresh --help")
  end
end
