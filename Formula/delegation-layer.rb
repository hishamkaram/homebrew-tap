class DelegationLayer < Formula
  desc "Durable supervised delegation for supported AI CLIs"
  homepage "https://github.com/hishamkaram/delegation-layer"
  version "0.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.11.0/delegation-layer_0.11.0_Darwin_arm64.tar.gz"
      sha256 "8a53749e50f2cfb6ca72a6ea19ea6f86191e4186a1edca83128c594483966d90"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.11.0/delegation-layer_0.11.0_Darwin_amd64.tar.gz"
      sha256 "63ca8d9e67c44da0b2d9b05bdf5ec947f3b8b51e1b51c517958574d2cc6816f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.11.0/delegation-layer_0.11.0_Linux_arm64.tar.gz"
      sha256 "e692d4121582df5f7c15452c050019756f0424f84ed83f6a84e40a91cd634f74"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.11.0/delegation-layer_0.11.0_Linux_amd64.tar.gz"
      sha256 "3c3eadd8232207e77fbf83aca331095ce0a462fc1d2f2f90fff248b22f12c117"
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
