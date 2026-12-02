require_relative "../lib/private_github_release_download_strategy"

cask "kterm" do
  version "0.16.0"
  sha256 "dd7a07991d35b7e19cf3c6496384520220c521b7808b3ebbc49b546f45046814"

  url "https://github.com/kkutsner/kterm/releases/download/v#{version}/Kterm-#{version}-arm64.zip",
      using: GitHubPrivateReleaseDownloadStrategy
  name "Kterm"
  desc "GPU-rendered terminal emulator with configurable neon post-processing"
  homepage "https://github.com/kkutsner/kterm"

  depends_on arch: :arm64
  depends_on :macos

  app "Kterm.app"
end
