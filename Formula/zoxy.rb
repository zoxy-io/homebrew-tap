class Zoxy < Formula
  desc "Zero-allocation L4/L7 edge proxy in Zig"
  homepage "https://zoxy.io/"
  license "MIT"

  livecheck do
    url "https://github.com/zoxy-io/zoxy"
    strategy :github_latest
  end

  # Apple Silicon only. There is no Intel macOS bottle from
  # 0.2.0 on: building one needs an Intel macOS runner, and
  # GitHub's is retired. Homebrew on an Intel Mac will report
  # that no bottle is available rather than download one that
  # cannot run, which is the failure worth having.
  on_macos do
    on_arm do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.1.0/zoxy-2.1.0-aarch64-macos.tar.gz"
      sha256 "267a33e14c96691bd959cdf5561069915c9ea8f194bd1178065e09f147816090"
    end
    on_intel do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.1.0/zoxy-2.1.0-x86_64-macos.tar.gz"
      sha256 "c323f953bb359af407017c9a18f37c5c356edcc036e0750872fa176cd6b23ec5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.1.0/zoxy-2.1.0-aarch64-linux.tar.gz"
      sha256 "a415b0e8fbc52e7d4ba9dab66b60d4a3a158b5293e1ed9e9fee44423290e8a55"
    end
    on_intel do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.1.0/zoxy-2.1.0-x86_64-linux.tar.gz"
      sha256 "4746446a18038d95b0a9f9dc760f0ff85253ad171940bdc6eb7e5bd48f55528e"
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
