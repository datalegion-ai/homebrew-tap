class DatalegionCli < Formula
  desc "CLI for the Data Legion API - agent-friendly, fully async"
  homepage "https://www.datalegion.ai"
  url "https://files.pythonhosted.org/packages/0f/58/854c393dfb8f9d9823d6d8ed741ef74c3dc120d207cc37238e087e9b4d8c/datalegion_cli-1.11.1.tar.gz"
  sha256 "0bb05175c0b0cd7462f5d1515082fbc2db33cd6ceef23b28306a29044ac05498"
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
