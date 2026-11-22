class DelegationLayer < Formula
  desc "Durable supervised delegation for supported AI CLIs"
  homepage "https://github.com/hishamkaram/delegation-layer"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.9.0/delegation-layer_0.9.0_Darwin_arm64.tar.gz"
      sha256 "c2503565bd0158be10371adce34aae941721b1288ed4098527c252cdfb168219"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.9.0/delegation-layer_0.9.0_Darwin_amd64.tar.gz"
      sha256 "6542156a35e6f7838878cf6eb6c56814446c27ed74c7805a61cda2af63d37321"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.9.0/delegation-layer_0.9.0_Linux_arm64.tar.gz"
      sha256 "b1bc3eab7863cca4f88b7a059ae65d1bf4f827222eeeb1d9f9f7505074cc6dd8"
    else
      url "https://github.com/hishamkaram/delegation-layer/releases/download/v0.9.0/delegation-layer_0.9.0_Linux_amd64.tar.gz"
      sha256 "4f9dd3699a6432d5a021de6bccfd18292a7843cfca2168ffc9993d3dcff20a8e"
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
