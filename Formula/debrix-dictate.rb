class DebrixDictate < Formula
  desc "Offline menu bar dictation for Apple silicon Macs"
  homepage "https://github.com/goyal-prateek/debrix-dictate"
  url "https://github.com/goyal-prateek/debrix-dictate/archive/refs/tags/v1.7.5.tar.gz"
  sha256 "d49f18ac60253ca17071f3ad23e9b3d8c4d7772225a2fc8cf328fe36242cc948"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on xcode: ["27.0", :build]
  depends_on "rust" => :build

  def fetch
    ENV["CARGO_HOME"] = buildpath/".cargo-home"
    system "cargo", "fetch", "--locked", "--target", "aarch64-apple-darwin",
           "--manifest-path", "Vendor/TinyASR/Cargo.toml"
  end

  def install
    ENV["CARGO_HOME"] = buildpath/".cargo-home"
    ENV["CARGO_NET_OFFLINE"] = "true"
    ENV["DEVELOPER_DIR"] = MacOS::Xcode.prefix.to_s
    # Swift macro subprocesses already run inside Homebrew's build sandbox.
    system "xcodebuild", "-quiet", "-project", "LocalDictation.xcodeproj",
           "-scheme", "Debrix Dictate", "-configuration", "Release",
           "-destination", "platform=macOS,arch=arm64", "-derivedDataPath", buildpath/"build",
           "OTHER_SWIFT_FLAGS=$(inherited) -Xfrontend -disable-sandbox",
           "CODE_SIGN_IDENTITY=-", "DEVELOPMENT_TEAM=", "DEBRIX_HOMEBREW_PREFIX=#{HOMEBREW_PREFIX}"
    libexec.install "build/Build/Products/Release/Debrix Dictate.app"
    system "xcrun", "swiftc", "-O", "-parse-as-library", "-swift-version", "6",
           "Scripts/install-homebrew-app.swift", "-o", libexec/"installer"

    (bin/"debrix-dictate").write <<~SH
      #!/bin/sh
      exec "#{opt_libexec}/installer" "#{opt_libexec}/Debrix Dictate.app" "$@"
    SH
  end

  def caveats
    <<~EOS
      Run debrix-dictate to install and open the app in Applications.
      Enable Open at Login or install updates from the app's Settings.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/debrix-dictate --version")
    assert_path_exists libexec/"Debrix Dictate.app/Contents/Resources/en-ru-uk.tzf"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", libexec/"Debrix Dictate.app"
  end
end
