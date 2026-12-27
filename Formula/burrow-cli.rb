class BurrowCli < Formula
  desc "Publish local Mac apps through Cloudflare Tunnel from the terminal"
  homepage "https://github.com/goyal-prateek/burrow"
  url "https://github.com/goyal-prateek/burrow/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "ec18c7ebd2ad9bd2ba73ca850c8d1fb4c919b5278e5ca7b83c76d303ac57a0de"
  license "MIT"

  depends_on :macos
  depends_on "cloudflared"
  depends_on "python@3.12"

  def install
    system "swiftc", "prototypes/keychain.swift", "-o", "keychain"
    libexec.install "burrow", "prototypes", "keychain"
    (bin/"burrow").write <<~SH
      #!/bin/sh
      if [ ! -x "${BURROW_HOME:-$HOME/.burrow}/cloudflared" ]; then
        export BURROW_BIN="${BURROW_BIN:-#{Formula["cloudflared"].opt_bin}/cloudflared}"
      fi
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/burrow" "$@"
    SH
  end

  test do
    assert_match "setup", shell_output("#{bin}/burrow setup --help")
    assert_match "publish", shell_output("#{bin}/burrow --help")
    assert_match "--expect", shell_output("#{bin}/burrow help publish")
    assert_match "--container", shell_output("#{bin}/burrow help recovery manage")
    assert_match "--wait", shell_output("#{bin}/burrow help")
    assert_predicate libexec/"keychain", :executable?
  end
end
