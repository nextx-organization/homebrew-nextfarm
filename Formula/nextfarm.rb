class Nextfarm < Formula
  desc "Command-line client for NextFarm AI: chat, API, keys and webhooks"
  homepage "https://developers.nextfarm.vn/docs/cli"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/nextx-organization/nextfarm-cli/releases/download/v0.3.4/nextfarm-darwin-arm64.tar.gz"
      sha256 "e900c05051fb90af2310fba6cefec2136b465d180234407e75bccfc79a8c1d76"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextfarm-cli/releases/download/v0.3.4/nextfarm-darwin-x64.tar.gz"
      sha256 "e4d0acca910851db2eea134eada61538f1d105aafc772a1462676048fce2a67e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/nextfarm-cli/releases/download/v0.3.4/nextfarm-linux-arm64.tar.gz"
      sha256 "9c20558c7cce6769d8f3eb4925c76645a239831dace80b03e7d7082b9fbc7f2e"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextfarm-cli/releases/download/v0.3.4/nextfarm-linux-x64.tar.gz"
      sha256 "08d3e4ebbf53837acf0127563e6aa607c1f7f847b7b7f98cc939a203562c7ae7"
    end
  end

  def install
    bin.install "nextfarm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nextfarm --version")
  end
end
