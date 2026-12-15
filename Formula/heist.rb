class Heist < Formula
  desc "Command-line interface for the Heist API"
  homepage "https://github.com/heist-security/heist-go"
  url "https://github.com/heist-security/heist-go/archive/refs/tags/cmd/heist/v0.12.0.tar.gz"
  sha256 "a62a4d2e300ebc855a5c51be36eaeef4327f4ab79e8c2267a7df52200db97487"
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
