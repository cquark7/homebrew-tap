class Withhold < Formula
  desc "Keep secrets off disk, out of logs, and away from AI coding agents"
  homepage "https://github.com/cquark7/withhold"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cquark7/withhold/releases/download/v#{version}/withhold-v#{version}-darwin-arm64.tar.gz"
      sha256 "a5f37ea68841e1f94d068be27fc24a779658ead72c659a38abb22fa42c9ef203"
    end
    on_intel do
      url "https://github.com/cquark7/withhold/releases/download/v#{version}/withhold-v#{version}-darwin-amd64.tar.gz"
      sha256 "c73ece8836fa6830915cd916e81d49d15562dfd53baa0478a019cda8d72ddd02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cquark7/withhold/releases/download/v#{version}/withhold-v#{version}-linux-arm64.tar.gz"
      sha256 "c0fa5e214e0ac4886679615be81116aae9a58f0daefb1566b7354f37e1bf14f5"
    end
    on_intel do
      url "https://github.com/cquark7/withhold/releases/download/v#{version}/withhold-v#{version}-linux-amd64.tar.gz"
      sha256 "610377186e8b304d7c2762c347f95075aad80399016c28d817db3d6820126890"
    end
  end

  def install
    bin.install "withhold"
    generate_completions_from_executable(bin/"withhold", "completion")
  end

  test do
    assert_match "withhold v#{version}", shell_output("#{bin}/withhold version")
    assert_match "keep secrets off disk", shell_output("#{bin}/withhold --help")
  end
end
