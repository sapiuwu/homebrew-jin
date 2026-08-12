class Jin < Formula
  desc "Passive OSINT and recon CLI toolkit (server info, port scan, tech-stack fingerprinting)"
  homepage "https://github.com/sapiuwu/jin"
  url "https://github.com/sapiuwu/jin/archive/refs/tags/v2.3.0.tar.gz"
  sha256 "08451369e6049c1a8a4af00bf01bc5610c3e301d3a3c30bee2df22d1ab91a465"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/"
  end

  test do
    assert_match "v2.3.0", shell_output("#{bin}/jin --help")
  end
end