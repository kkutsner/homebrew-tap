require_relative "../lib/private_github_release_download_strategy"

cask "kterm" do
  version "0.17.2"
  sha256 "288a76dd87cdd5d216e0b5cefffcf62327a15b207b910587234fa6a3a2f04b07"

  url "https://github.com/kkutsner/kterm/releases/download/v#{version}/Kterm-#{version}-arm64.zip",
      using: GitHubPrivateReleaseDownloadStrategy
  name "Kterm"
  desc "GPU-rendered terminal emulator with configurable neon post-processing"
  homepage "https://github.com/kkutsner/kterm"

  depends_on arch: :arm64
  depends_on :macos

  app "Kterm.app"
end
