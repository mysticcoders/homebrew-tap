class Dragonscan < Formula
  include Language::Python::Virtualenv

  desc "Score how ready a git repository is for AI coding agents"
  homepage "https://dragonscan.ai"
  url "https://files.pythonhosted.org/packages/d2/ec/a889b735676816ec81c17e068dd47b8ea5022661761bc94a1db9e67f8941/dragonscan-0.3.2.tar.gz"
  sha256 "c0c73afb37ecd35586d21d1ce6c1b31fb75d37f367a4a1511c0a43e23b591d9b"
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
