class Pmcpg < Formula
  desc "Private MCP Gateway: local-first gateway between AI clients and MCP servers"
  homepage "https://github.com/baobab-tech/pMCPg"
  version "0.1.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.8/pmcpg-0.1.8-darwin-arm64.tar.gz"
      sha256 "b2cbff890e1bcac8de3bb3614524343ca1f6ca3fd68faae663b53992ccc2473d"
    end
    on_intel do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.8/pmcpg-0.1.8-darwin-x64.tar.gz"
      sha256 "9b00e83edd680374c2027aeb097d788585c0f86fa27d3db20f62fff9d6a1ddb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.8/pmcpg-0.1.8-linux-arm64.tar.gz"
      sha256 "04affdfe6bc44a2dd67114a9c7b7c06f91e8a32d2e23273a48f92555493cc71e"
    end
    on_intel do
      url "https://github.com/baobab-tech/pMCPg/releases/download/v0.1.8/pmcpg-0.1.8-linux-x64.tar.gz"
      sha256 "cb4b985197f32b187cc7b634c83ceaec69c83dabc008e45ca77dcd518ce821c9"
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
