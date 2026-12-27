class BurrowCli < Formula
  desc "Publish local Mac apps through Cloudflare Tunnel from the terminal"
  homepage "https://github.com/goyal-prateek/burrow"
  url "https://github.com/goyal-prateek/burrow/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "b108625d2d421fd7542fae921a157a5232970e634860ef20e5d04e51c001e532"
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
    assert_predicate libexec/"keychain", :executable?
  end
end
