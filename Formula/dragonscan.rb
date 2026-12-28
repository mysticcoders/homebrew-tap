class Dragonscan < Formula
  include Language::Python::Virtualenv

  desc "Score how ready a git repository is for AI coding agents"
  homepage "https://dragonscan.ai"
  url "https://files.pythonhosted.org/packages/01/be/0c7576f2478053ff5b9b4e823122c60b836d59cbb014527e826bd6ee507d/dragonscan-0.3.0.tar.gz"
  sha256 "28b192e82c902e3687e9f9029227d9ad7ea94dc83d36dd8c2c3e3364be4973d9"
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
