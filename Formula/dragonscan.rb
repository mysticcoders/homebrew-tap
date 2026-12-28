class Dragonscan < Formula
  include Language::Python::Virtualenv

  desc "Score how ready a git repository is for AI coding agents"
  homepage "https://dragonscan.ai"
  url "https://files.pythonhosted.org/packages/b0/c3/1e1cc14a7fe517ab0fd4899a00117ee3a84c5d0d6a52a9b121e1cbe8b903/dragonscan-0.2.0.tar.gz"
  sha256 "506f92ad013317d210aef577b23e3afa71f21478a279658db7070004611cdf75"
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
