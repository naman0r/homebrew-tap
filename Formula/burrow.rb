class Burrow < Formula
  desc "Turn recurring code review findings into rules your coding agents follow"
  homepage "https://burrow-reviews.vercel.app"
  url "https://github.com/naman0r/burrow/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "414aa68ca5edfb1df34c1a3f5ead1f0f1025577aa4c81cf359303e355e5754ec"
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
