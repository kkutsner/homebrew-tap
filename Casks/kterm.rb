require_relative "../lib/private_github_release_download_strategy"

cask "kterm" do
  version "0.17.1"
  sha256 "5c0eadf16b06b28549d79c283428d0c14cf0c0a852ec2ed7cfdfbd2cf3bd61da"

  url "https://github.com/kkutsner/kterm/releases/download/v#{version}/Kterm-#{version}-arm64.zip",
      using: GitHubPrivateReleaseDownloadStrategy
  name "Kterm"
  desc "GPU-rendered terminal emulator with configurable neon post-processing"
  homepage "https://github.com/kkutsner/kterm"

  depends_on arch: :arm64
  depends_on :macos

  app "Kterm.app"
end
