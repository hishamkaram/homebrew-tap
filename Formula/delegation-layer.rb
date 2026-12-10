class DelegationLayer < Formula
  desc "Durable supervised delegation for supported AI CLIs"
  homepage "https://github.com/hishamkaram/delegation-layer"
  version "0.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.12.0/delegation-layer_0.12.0_Darwin_arm64.tar.gz"
      sha256 "a48ced877d6cf5d6c0a5023ab3766610dfffe6aba40757db9b8d9e585e7207c2"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.12.0/delegation-layer_0.12.0_Darwin_amd64.tar.gz"
      sha256 "1a2854bda126e49b2b198a65120e7beeb1157e437f389cb5ba67ea4e71118a44"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.12.0/delegation-layer_0.12.0_Linux_arm64.tar.gz"
      sha256 "0c65b63d355c7819c04ea1e9f64e2fe2ab5be9607a12fbedd669ba2bf5485744"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.12.0/delegation-layer_0.12.0_Linux_amd64.tar.gz"
      sha256 "d5b5338fdfd3660b68025f009c4205500ab3dfa36a9cdd95622a450b63b36a24"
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
