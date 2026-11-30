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
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.0.0/zoxy-2.0.0-aarch64-macos.tar.gz"
      sha256 "55ff2b55e3d457654f69319ef59ce92684909a8a0a0b8f8e46ac26cf1e760d5f"
    end
    on_intel do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.0.0/zoxy-2.0.0-x86_64-macos.tar.gz"
      sha256 "e34be7c5c0a531cff297f41976a4e3de094c05eef4277548807517de78e137bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.0.0/zoxy-2.0.0-aarch64-linux.tar.gz"
      sha256 "e9f789f5c0787a40b8766594a799ae7d7fb6313dec1d363debb2dcf316517359"
    end
    on_intel do
      url "https://github.com/zoxy-io/zoxy/releases/download/v2.0.0/zoxy-2.0.0-x86_64-linux.tar.gz"
      sha256 "ffe37c382172f3b4cbaaf80e85593991e408a25b5015563f9ff0b0be12dbbaf8"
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
