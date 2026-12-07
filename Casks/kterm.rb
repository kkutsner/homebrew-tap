require_relative "../lib/private_github_release_download_strategy"

cask "kterm" do
  version "0.17.0"
  sha256 "d3e1b0fede0ffe60b1b211929b90e46686d5b504dedf68cdbdc5f9749fdcd369"

  url "https://github.com/kkutsner/kterm/releases/download/v#{version}/Kterm-#{version}-arm64.zip",
      using: GitHubPrivateReleaseDownloadStrategy
  name "Kterm"
  desc "GPU-rendered terminal emulator with configurable neon post-processing"
  homepage "https://github.com/kkutsner/kterm"

  depends_on arch: :arm64
  depends_on :macos

  app "Kterm.app"
end
