class DelegationLayer < Formula
  desc "Durable supervised delegation for supported AI CLIs"
  homepage "https://github.com/hishamkaram/delegation-layer"
  version "0.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.13.0/delegation-layer_0.13.0_Darwin_arm64.tar.gz"
      sha256 "34e89f6e032ce1e330a52f01c1d582b6ec13e3a7b6a8f221345c74ecb1825e07"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.13.0/delegation-layer_0.13.0_Darwin_amd64.tar.gz"
      sha256 "5d882f198bed7c62b7e3a0b2b2714b05b53645ee139d17b77598857b0d2b1c32"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.13.0/delegation-layer_0.13.0_Linux_arm64.tar.gz"
      sha256 "6e55717b708f2e080c9bec9659a28425f7e87a4ca5bf504fb867a6bb7525de6a"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.13.0/delegation-layer_0.13.0_Linux_amd64.tar.gz"
      sha256 "4e58e0d6fb435daf954c6d6a60778c97f96a379be1c1dbb202075751be7ef5f4"
    end
  end

  def install
    bin.install "delegate"
    bin.install "delegate-run"
    libexec.install "pueue", "pueued"
  end

  test do
    assert_match "delegate #{version}", shell_output("#{bin}/delegate version")
    system bin/"delegate", "providers", "--json"
    assert_match "pueue ", shell_output("#{libexec}/pueue --version")
    assert_match "pueued ", shell_output("#{libexec}/pueued --version")
  end
end
