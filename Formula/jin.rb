class Jin < Formula
  desc "Passive OSINT and recon CLI toolkit (server info, port scan, tech-stack fingerprinting)"
  homepage "https://github.com/sapiuwu/jin"
  url "https://github.com/sapiuwu/jin/archive/refs/tags/v2.8.0.tar.gz"
  sha256 "48e0226d6cf20bb8658bca231bf607b74c38b705c8a7bfbf2a4e5899c2caddcb"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    ldflags = "-X github.com/aliftech/jin/internal/version.Version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/jin --help")
  end
end