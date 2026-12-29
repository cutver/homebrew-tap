class Cutver < Formula
  desc "Cut a release. Bump SemVer. Every project, every language"
  homepage "https://github.com/cutver/cutver"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v2.4.0/cutver-plugins-2.4.0-macos-arm64.tar.gz"
      sha256 "ec933f9bbb2a296c338b86940674daac2110932a67c76956d4b4bffe11a605f5"
    end
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v2.4.0/cutver-plugins-2.4.0-macos-x86_64.tar.gz"
      sha256 "13368a860ca8dc7aece1e55758fa77597fc24eef067eb49e442fff29638e34fc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cutver/cutver/releases/download/v2.4.0/cutver-plugins-2.4.0-linux-musl-x86_64.tar.gz"
      sha256 "07e46c72056e6c22398d7514b3f8aafa9b63c93789bf94a9d3a240643a0e026b"
    end
    on_arm do
      url "https://github.com/cutver/cutver/releases/download/v2.4.0/cutver-plugins-2.4.0-linux-musl-arm64.tar.gz"
      sha256 "eef4136b0af4e32ee342c4be19ad0c2a6c6ac602ad2c8fb44a8ee251954cd81f"
    end
  end

  def install
    bin.install "cutver"
    bin.install "cutver-mcp"
  end

  test do
    assert_match "cutver #{version}", shell_output("#{bin}/cutver --version")
  end
end
