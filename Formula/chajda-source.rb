class ChajdaSource < Formula
  desc "Build Chajda filename search locally from Rust and Swift sources"
  homepage "https://github.com/leopard627/Chajda"
  url "https://github.com/leopard627/Chajda/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "f74458ffe2443a8cd4e23d624ee13e10fb8f65e51c9c32afb70523ce9e549dfb"
  license "MIT"

  option "with-local-rust", "Use the Rust toolchain in HOMEBREW_CHAJDA_RUST_BIN"

  depends_on "rust" => :build if build.without? "local-rust"
  depends_on xcode: :build
  depends_on macos: :sonoma

  def install
    if build.with? "local-rust"
      rust_bin = ENV.fetch("HOMEBREW_CHAJDA_RUST_BIN")
      ENV.prepend_path "PATH", rust_bin
    end
    ENV["CARGO_HOME"] = buildpath/".cargo"
    ENV["CLANG_MODULE_CACHE_PATH"] = buildpath/".clang-cache"
    ENV["SWIFTPM_MODULECACHE_OVERRIDE"] = buildpath/".swift-cache"
    # SwiftPM cannot apply a nested sandbox inside the Homebrew build sandbox.
    inreplace "Scripts/build.sh", "swift build -c", "swift build --disable-sandbox -c"
    system "make", "build"
    libexec.install "dist/Chajda.app"
    (bin/"chajda").write <<~EOS
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/Chajda.app"
    EOS
  end

  def caveats
    <<~EOS
      Launch the locally built Mac app with:
        chajda
    EOS
  end

  test do
    app = libexec/"Chajda.app"
    assert_predicate app/"Contents/MacOS/Chajda", :executable?
    plist = app/"Contents/Info.plist"
    actual = shell_output("/usr/bin/plutil -extract CFBundleShortVersionString raw #{plist}").strip
    assert_equal version.to_s, actual
    system "/usr/bin/codesign", "--verify", "--strict", app
  end
end
