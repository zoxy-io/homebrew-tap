class Zoxy < Formula
  desc "Zero-allocation L4/L7 edge proxy in Zig"
  homepage "https://zoxy.io/"
  license "MIT"

  livecheck do
    url "https://github.com/zoxy-io/zoxy"
    strategy :github_latest
  end

  # Both Mac architectures. The Intel binary is cross-compiled on
  # Apple Silicon and smoke-tested there under Rosetta 2, so it
  # keeps the default x86_64 baseline rather than the Linux
  # build's x86_64_v3.
  on_macos do
    on_arm do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.1.1/zoxy-2.1.1-aarch64-macos.tar.gz"
      sha256 "959e1c85c053c51b6aaee6b88dc6bfd72f3b7eaed24e387acd87869dc05181f1"
    end
    on_intel do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.1.1/zoxy-2.1.1-x86_64-macos.tar.gz"
      sha256 "0f5ed1e941f78e30abe533e8a8c8a7e3addd118bde9fd3da5bd6dbd2c3a4227f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.1.1/zoxy-2.1.1-aarch64-linux.tar.gz"
      sha256 "d03a09cb19e01a9c0a6f1d4c3de39962e9fff7e4eec57dbbdc2a81f3994d5ee6"
    end
    on_intel do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.1.1/zoxy-2.1.1-x86_64-linux.tar.gz"
      sha256 "b1f7d47eadbb33f4e894a42aadd1ae5f2e0fdcb910fbad17b82c9dff345e8551"
    end
  end

  def install
    bin.install "zoxy"
  end

  test do
    output = shell_output("#{bin}/zoxy #{testpath}/missing.json 2>&1", 1)
    assert_match "cannot read config", output
  end
end
