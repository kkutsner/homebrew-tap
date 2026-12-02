require_relative "../lib/private_github_release_download_strategy"

class Kvim < Formula
  desc "Modal terminal editor with an asynchronous, cross-platform architecture"
  homepage "https://github.com/kkutsner/kvim"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/kkutsner/kvim/releases/download/v0.18.0/kvim-0.18.0-aarch64-apple-darwin.tar.gz",
          using: GitHubPrivateReleaseDownloadStrategy
      sha256 "23263b99d8cc3437fdda75c63042859d571138109d4c82839380c1e34d95e251"
    end

    on_intel do
      url "https://github.com/kkutsner/kvim/releases/download/v0.18.0/kvim-0.18.0-x86_64-apple-darwin.tar.gz",
          using: GitHubPrivateReleaseDownloadStrategy
      sha256 "73403199a017f4c6f62376f284fa3e42bc081bd816dff2e7e01af80727acc3d9"
    end
  end

  def install
    bin.install "kvim"
  end

  test do
    assert_equal "kvim #{version}\n", shell_output("#{bin}/kvim --version")
  end
end
