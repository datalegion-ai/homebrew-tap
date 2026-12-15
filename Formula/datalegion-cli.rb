class DatalegionCli < Formula
  desc "CLI for the Data Legion API - agent-friendly, fully async"
  homepage "https://www.datalegion.ai"
  url "https://files.pythonhosted.org/packages/c1/73/4fa956996e0de74370dabe5a7b162334f46f89d97c724589900bb474e8db/datalegion_cli-1.11.0.tar.gz"
  sha256 "7616d45a5448dc7e1759a7af6dc8c0a5996c8c3f602d077dc3827e1a50b41b4e"
  license "MIT"

  depends_on "python@3.15"

  def install
    venv = libexec/"venv"
    system "python3.15", "-m", "venv", venv
    system venv/"bin/pip", "install", buildpath
    bin.install_symlink Dir[venv/"bin/datalegion-cli"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/datalegion-cli version")
  end
end
