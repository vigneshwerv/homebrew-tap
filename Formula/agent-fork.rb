class AgentFork < Formula
  desc "Print the command that forks the Claude Code or Codex conversation in a Rex pane"
  homepage "https://github.com/vigneshwerv/agent-fork"
  url "https://github.com/vigneshwerv/agent-fork/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "526f24a825292a30466c11ae1a867224889e68a832b8d78c38e146283c4acd06"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    output = shell_output("#{bin}/agent-fork detect 2>&1", 1)
    assert_match "--block is required", output
  end
end
