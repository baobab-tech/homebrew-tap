class Pmcpg < Formula
  desc "Private MCP Gateway: local-first gateway between AI clients and MCP servers"
  homepage "https://github.com/baobab-tech/pMCPg"
  version "0.1.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.10/pmcpg-0.1.10-darwin-arm64.tar.gz"
      sha256 "578a5d3531fa2b35f2d6b0a8c60bb70888b22bfef811e948f24116caf132f5a9"
    end
    on_intel do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.10/pmcpg-0.1.10-darwin-x64.tar.gz"
      sha256 "b677857159fdaf81e1834fda8aa6715af9780627f7624a27f85360b95f7ce7b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.10/pmcpg-0.1.10-linux-arm64.tar.gz"
      sha256 "3330d8b026d54bde68d37d5592a4fa35cc67c797597a26d9c569c94b94c9108d"
    end
    on_intel do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.10/pmcpg-0.1.10-linux-x64.tar.gz"
      sha256 "b274430aca1d88b68b25357b5a70df2891d090a2647366984d3b8e3093543757"
    end
  end

  def install
    bin.install "pmcpg"
  end

  service do
    run [opt_bin/"pmcpg", "serve"]
    keep_alive successful_exit: false
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pmcpg version").strip
  end
end
