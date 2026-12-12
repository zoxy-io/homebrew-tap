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
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.2.0/zoxy-2.2.0-aarch64-macos.tar.gz"
      sha256 "f30f128c6f78e9cf64af2857cbea53fbc90842f24dc6976b1fde4f43b3e7b1bd"
    end
    on_intel do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.2.0/zoxy-2.2.0-x86_64-macos.tar.gz"
      sha256 "96956f8093b7bc117c6de29d2eb7dfecb98ecb74e0a32adf01d37463f28c1840"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.2.0/zoxy-2.2.0-aarch64-linux.tar.gz"
      sha256 "bb6884614601ba4bfea4af1dcbc48894d686b3ab480d3613c3748caeaabc28c0"
    end
    on_intel do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.2.0/zoxy-2.2.0-x86_64-linux.tar.gz"
      sha256 "d667a21172afdba5c986a3cfcaaca7d690de7ec44aa87d15bd516393838c9382"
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
