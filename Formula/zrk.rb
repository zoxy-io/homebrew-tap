class Zrk < Formula
  desc "Constant-throughput HTTP load generator in Zig"
  homepage "https://zoxy.io/zrk"
  license "MIT"

  livecheck do
    url "https://github.com/zoxy-io/zrk"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/zoxy-io/zrk/releases/download/v3.1.0/zrk-3.1.0-aarch64-macos.tar.gz"
      sha256 "4f362040b961e3373239b724f893c535ea3afc6e715b4f631e9b857ac58aa221"
    end
    on_intel do
      url "https://github.com/zoxy-io/zrk/releases/download/v3.1.0/zrk-3.1.0-x86_64-macos.tar.gz"
      sha256 "d8500ba61640c22dd0625da00f0311e24f44a04d4c5a8af34a690d3af29c36b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zoxy-io/zrk/releases/download/v3.1.0/zrk-3.1.0-aarch64-linux.tar.gz"
      sha256 "9bb1ca6f124ae818e8e8eaee0ac4b682292b23fa1674c3687a07f8a5b220b627"
    end
    on_intel do
      url "https://github.com/zoxy-io/zrk/releases/download/v3.1.0/zrk-3.1.0-x86_64-linux.tar.gz"
      sha256 "e9c413ab227a0c32a50041ad45d764ef79c27a8d9664f3c5b80e9b4d7f07bd77"
    end
  end

  def install
    bin.install "zrk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zrk --version")
  end
end
