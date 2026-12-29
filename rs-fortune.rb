class RsFortune < Formula
  desc "Rust version of fortune"
  homepage "https://github.com/zuisong/rs-fortune"
  url "https://github.com/zuisong/rs-fortune/releases/download/v0.11.0/rs-fortune-universal-apple-darwin.tar.gz"
  sha256 "8b472d27b9ab4c9a1302f42ad3f86826a1d8f73eba2d3a8698d49d40229329fd"
  license "MIT"

  def install
    bin.install "rs-fortune"
    generate_completions_from_executable(bin/"rs-fortune", "completions", "--shell")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rs-fortune -h")
  end
end
