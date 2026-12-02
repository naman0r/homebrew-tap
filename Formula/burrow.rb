class Burrow < Formula
  desc "Turn recurring code review findings into rules your coding agents follow"
  homepage "https://burrow-reviews.vercel.app"
  url "https://github.com/naman0r/burrow/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "ec76a71f78719d6b4add1d103273eb9e8460fafe993999d5f6788853c9d2693a"
  license "MIT"

  depends_on "node"

  def install
    # Node runs the TypeScript sources directly; it has no runtime dependencies to install.
    libexec.install "src", "package.json"
    (bin/"burrow").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/src/cli.ts" "$@"
    SH
  end

  test do
    assert_match "Usage: burrow", shell_output("#{bin}/burrow --help")
    system bin/"burrow", "demo"
    assert_match "Recurring patterns", (testpath/".burrow/out/example__shop/report.md").read
  end
end
