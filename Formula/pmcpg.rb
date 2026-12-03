class Pmcpg < Formula
  desc "Private MCP Gateway: local-first gateway between AI clients and MCP servers"
  homepage "https://github.com/baobab-tech/pMCPg"
  version "0.1.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.9/pmcpg-0.1.9-darwin-arm64.tar.gz"
      sha256 "be200853b50c44f5d977a8f5c5915d282f81eb8daa877df549d9b7197038da19"
    end
    on_intel do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.9/pmcpg-0.1.9-darwin-x64.tar.gz"
      sha256 "aed53864db80916dda9389ca6e2628e6c7b320268fa168b5d25da4216457359c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.9/pmcpg-0.1.9-linux-arm64.tar.gz"
      sha256 "c605235cbadd806bb1475552bbf9fc361c03d3cbd68486a2ea5a7ba6b3f7850f"
    end
    on_intel do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.9/pmcpg-0.1.9-linux-x64.tar.gz"
      sha256 "99972f7aa359f55971aa9d8985de3bd3edab51c1753a72230a4d0643fa37a3a6"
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
