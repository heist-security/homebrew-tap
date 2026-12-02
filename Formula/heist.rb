class Heist < Formula
  desc "Command-line interface for the Heist API"
  homepage "https://github.com/heist-security/heist-go"
  url "https://github.com/heist-security/heist-go/archive/refs/tags/cmd/heist/v0.10.0.tar.gz"
  sha256 "9c7802911e6fbcd4c588258faebe4c151dc51929f11b864733006f9ee6d408a9"
  license "MIT"

  # SDK releases (vX.Y.Z) share the repository; only CLI tags are releases of this formula.
  livecheck do
    url :stable
    regex(%r{^cmd/heist/v?(\d+(?:\.\d+)+)$}i)
  end

  depends_on "go" => :build

  def install
    # cmd/heist/go.work points at the SDK source in the tarball. Release builds
    # and `go install` ignore it and use the SDK version pinned in go.mod.
    ENV["GOWORK"] = "off"
    cd "cmd/heist" do
      system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version}")
    end
  end

  test do
    assert_match "heist v#{version}", shell_output("#{bin}/heist version")
  end
end
