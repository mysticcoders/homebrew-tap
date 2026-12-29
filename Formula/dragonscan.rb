class Dragonscan < Formula
  include Language::Python::Virtualenv

  desc "Score how ready a git repository is for AI coding agents"
  homepage "https://dragonscan.ai"
  url "https://files.pythonhosted.org/packages/97/5d/ce8760d14cf25b43e9062651be527181cf79b0c21342fe0f5d09edb81c6d/dragonscan-0.3.4.tar.gz"
  sha256 "5f3259096d6984e6f87579504e7dea1fd0d75b1aa4b196f4d3018ba519735044"
  license "Apache-2.0"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    system "git", "init", "--quiet", "repo"
    (testpath/"repo/README.md").write "# Example\n"
    system "git", "-C", "repo", "add", "README.md"
    report = JSON.parse(shell_output("#{bin}/dragonscan repo --yes --json"))
    assert_kind_of Integer, report["score"]
  end
end
