class Lazypost < Formula
  desc "Lazygit-style terminal HTTP client"
  homepage "https://github.com/mc-akash/lazypost"
  url "https://github.com/mc-akash/lazypost/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "2259bd9f745b91f9f226947978c5c92d39059864f3ce317366769de1f7128800"
  license "MIT"
  head "https://github.com/mc-akash/lazypost.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.buildVersion=v#{version}"), "./cmd/lazypost"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazypost -version")
  end
end
