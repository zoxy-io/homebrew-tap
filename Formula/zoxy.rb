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
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.3.0/zoxy-2.3.0-aarch64-macos.tar.gz"
      sha256 "3fc85e7d6f5bbd1e69eeb7a6a4a581f8f85e9875cd26abc4eb258e5311ec6b22"
    end
    on_intel do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.3.0/zoxy-2.3.0-x86_64-macos.tar.gz"
      sha256 "ebfe6058ebc184d7a3bc51f132063dedb6abe586f782f26d85ae323a0abc94e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.3.0/zoxy-2.3.0-aarch64-linux.tar.gz"
      sha256 "fc86092608f7d670c8f89bc20e901b7034103c7569fef959e2601a96408d4b05"
    end
    on_intel do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.3.0/zoxy-2.3.0-x86_64-linux.tar.gz"
      sha256 "d2eb72a2c0105fa39794a3911bf65e054f789af4bc2e0911aaa45678b43b304e"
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
