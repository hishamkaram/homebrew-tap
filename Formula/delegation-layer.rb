class DelegationLayer < Formula
  desc "Durable supervised delegation for supported AI CLIs"
  homepage "https://github.com/hishamkaram/delegation-layer"
  version "0.11.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.11.1/delegation-layer_0.11.1_Darwin_arm64.tar.gz"
      sha256 "32ad9ef61d0c531847751229e96a21e236fce21744f7201a8c527dffc35ee7d6"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.11.1/delegation-layer_0.11.1_Darwin_amd64.tar.gz"
      sha256 "c51ee6c5459749d1d55af4bdc73a9007c5b183bfd9d998711d7f2174a131ecff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.11.1/delegation-layer_0.11.1_Linux_arm64.tar.gz"
      sha256 "06773331055aee450f1cada35423ca2bf8b3b738f9d9062f4f56b4c059434581"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.11.1/delegation-layer_0.11.1_Linux_amd64.tar.gz"
      sha256 "c915019e4eb0991550fb6d7ffc2540b3ee9bb7ffa1c55a61821da22aa6982be2"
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
