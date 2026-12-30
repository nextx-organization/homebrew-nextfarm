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
      url "https://github.com/nextx-organization/nextfarm-cli/releases/download/v0.4.0/nextfarm-darwin-arm64.tar.gz"
      sha256 "a86d8d593b9c0d96d4af2f9bb966546e7cb6434f5a24813bbe05e110e6df3a98"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextfarm-cli/releases/download/v0.4.0/nextfarm-darwin-x64.tar.gz"
      sha256 "bfb906f03c047ada72f304d2d2e41c6106fc3faaeac9df78a86cc1205d63320f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nextx-organization/nextfarm-cli/releases/download/v0.4.0/nextfarm-linux-arm64.tar.gz"
      sha256 "07ef625e4d0e997a0cee9236189c926008f9e6158735c35294b3298246562836"
    end
    on_intel do
      url "https://github.com/nextx-organization/nextfarm-cli/releases/download/v0.4.0/nextfarm-linux-x64.tar.gz"
      sha256 "5720db51951e91ed0c7c908f47a46f15d7019e24aea6c2e15755de6abe526e7e"
    end
  end

  def install
    bin.install "nextfarm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nextfarm --version")
  end
end
