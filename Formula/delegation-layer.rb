class DelegationLayer < Formula
  desc "Durable supervised delegation for supported AI CLIs"
  homepage "https://github.com/hishamkaram/delegation-layer"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.10.0/delegation-layer_0.10.0_Darwin_arm64.tar.gz"
      sha256 "0426f9dfbaed43d4c9e7240a54bb10f9a180e55d54eb01345b229d26559c9dbc"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.10.0/delegation-layer_0.10.0_Darwin_amd64.tar.gz"
      sha256 "5838476b2367e6d92e33fc6f2e446ea44b4962e8d6136ca897645ae5c71c48d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.10.0/delegation-layer_0.10.0_Linux_arm64.tar.gz"
      sha256 "36dad2b721dc4893470caefcff8c7a0b21ccc015d5bf85fb347e57ab312bab2c"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.10.0/delegation-layer_0.10.0_Linux_amd64.tar.gz"
      sha256 "19f1c9564fa16e2a9d906ebfa95c026fd25bb4668ff662a5be766d3067679157"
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
