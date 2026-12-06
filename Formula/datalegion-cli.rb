class DatalegionCli < Formula
  desc "CLI for the Data Legion API - agent-friendly, fully async"
  homepage "https://www.datalegion.ai"
  url "https://files.pythonhosted.org/packages/dc/d1/f63f4e843239b88413df9a6b9c91899367a74a4c083a6a03d7305752dea4/datalegion_cli-1.10.3.tar.gz"
  sha256 "6a8f2ea8397697eeadb286117542b7c8c52aa233c885e3e811a4926284e62e28"
  license "MIT"

  depends_on "python@3.15"

  def install
    venv = libexec/"venv"
    system Formula["python@3.15"].opt_bin/"python3.15", "-m", "venv", venv
    system venv/"bin/pip", "install", buildpath
    bin.install_symlink Dir[venv/"bin/datalegion-cli"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/datalegion-cli version")
  end
end
