class RexAgentFork < Formula
  desc "Print the command that forks the Claude Code or Codex conversation in a Rex pane"
  homepage "https://github.com/vigneshwerv/rex-agent-fork"
  url "https://github.com/vigneshwerv/rex-agent-fork/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "26619bb9ee2cbf3cb13ca46c06a638780dba40eed5bcc57abbd3fb80618c5864"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args
  end

  test do
    output = shell_output("#{bin}/rex-agent-fork detect 2>&1", 1)
    assert_match "--block is required", output
  end
end
