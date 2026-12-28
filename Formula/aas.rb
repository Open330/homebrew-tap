class Aas < Formula
  desc "Agent Account Switcher: multi-account switcher for LLM coding agents"
  homepage "https://github.com/Open330/aas"
  version "0.2.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Open330/aas/releases/download/v#{version}/aas-aarch64-apple-darwin.tar.gz"
      sha256 "7dfbfb4a32b5d393daa9a57b92a1dec5e4c4d5aff02916e1abf11a180bdf9b3f"
    else
      url "https://github.com/Open330/aas/releases/download/v#{version}/aas-x86_64-apple-darwin.tar.gz"
      sha256 "4e61fdb2bb924b654af46ed7728c686d1c8618085d8fd7cd2dc3ee8f90684c3a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Open330/aas/releases/download/v#{version}/aas-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dbc47e37ee38c24c1e81c45c11bddc73a5eca2786f40ef3c9d9199195cd3289c"
    else
      url "https://github.com/Open330/aas/releases/download/v#{version}/aas-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63893d25f4daafc3fbffb7d21223ffce76c18cc1105d4bcb56ff1820d7d549d4"
    end
  end

  def install
    bin.install "aas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aas --version")
  end
end
