class DatalegionCli < Formula
  desc "CLI for the Data Legion API - agent-friendly, fully async"
  homepage "https://www.datalegion.ai"
  url "https://files.pythonhosted.org/packages/24/a0/f43f7556ae713f4646f0d871c4e8c0c42c001a64f595f8691c6fd5f6b6d4/datalegion_cli-1.10.4.tar.gz"
  sha256 "a0dca3ca582694fed814d9a9ba0775bace878d1a1d823b7153cc22fad580a684"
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
