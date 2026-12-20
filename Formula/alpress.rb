class Alpress < Formula
  desc "Compress terminal output for coding agents and replay the original locally"
  homepage "https://github.com/leopard627/AlPress-CLI"
  url "https://github.com/leopard627/AlPress-CLI/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "cd41fcf8224698544e8a24c58c67a764749161ddbbf2251d6d37b15a612763d7"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--offline", *std_cargo_args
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
