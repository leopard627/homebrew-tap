class Alpress < Formula
  desc "Compress terminal output for coding agents and replay the original locally"
  homepage "https://github.com/leopard627/AlPress-CLI"
  # Intel macOS no longer has bottles for the full Rust build chain.
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/leopard627/AlPress-CLI/releases/download/v0.3.0/AlPress-0.3.0-macOS.zip"
    version "0.3.0"
    sha256 "ceed31cc764a5c2fa3a0ed113a45a22b82cf0eb601f65efbb8f6ad94d50c88a5"
  else
    url "https://github.com/leopard627/AlPress-CLI/archive/refs/tags/v0.3.0.tar.gz"
    sha256 "cd41fcf8224698544e8a24c58c67a764749161ddbbf2251d6d37b15a612763d7"
  end
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/leopard627/homebrew-tap/releases/download/alpress-0.3.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation,  arm64_tahoe:   "8ab36b615cb1d82e03c07f98240cafbc214e86ac0547e6eb5c303a385f7b67c6"
    sha256 cellar: :any_skip_relocation,  arm64_sequoia: "61c432a27939ee9b5af63830bc03ff8e1dd621de47bd1093e6ad41e24983bf9a"
    sha256 cellar: :any,                  x86_64_linux:  "39d7093f7723d45134b821ac43bd23880ea9f18f4effd725b5a4a91c7bee2033"
  end

  depends_on "rust" => :build unless OS.mac? && Hardware::CPU.intel?

  def install
    if OS.mac? && Hardware::CPU.intel?
      bin.install "alpress"
    else
      system "cargo", "install", "--offline", *std_cargo_args
    end
  end

  test do
    assert_equal "alpress #{version}", shell_output("#{bin}/alpress --version").strip
    assert_equal "tests", shell_output("#{bin}/alpress detect -- cargo test").strip

    log = (1..40).map { |i| "test cart::price_#{i} ... ok\n" }.join
    log << "test cart::refund ... FAILED\nassertion failed at src/cart.rs:87\n"
    output = pipe_output("#{bin}/alpress pack tests", log, 0)
    assert_match "src/cart.rs:87", output
    ref = output[/\[alpress original (\d+)\]/, 1]
    refute_nil ref
    assert_equal log, shell_output("#{bin}/alpress original #{ref}")
  end
end
