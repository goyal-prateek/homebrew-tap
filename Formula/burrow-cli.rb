class BurrowCli < Formula
  desc "Publish local Mac apps through Cloudflare Tunnel from the terminal"
  homepage "https://github.com/goyal-prateek/burrow"
  url "https://github.com/goyal-prateek/burrow/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d8a79d67446bec7dfd0c13d5604a1adeae210018f424b58bec7418d93ceae439"
  license "MIT"

  depends_on :macos
  depends_on "python@3.12"

  def install
    system "swiftc", "prototypes/keychain.swift", "-o", "keychain"
    libexec.install "burrow", "prototypes", "keychain"
    (bin/"burrow").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/burrow" "$@"
    SH
  end

  test do
    assert_match "Cloudflare setup", shell_output("#{bin}/burrow setup")
    assert_match "publish", shell_output("#{bin}/burrow --help")
    assert_predicate libexec/"keychain", :executable?
  end
end
