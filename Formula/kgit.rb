class Kgit < Formula
  desc "Fast, Git-first terminal interface"
  homepage "https://github.com/kkutsner/kgit"
  # kgit releases do not ship macOS binaries yet, so build from the tagged source.
  # The repository is private; git uses your configured credentials to clone it.
  url "https://github.com/kkutsner/kgit.git",
      tag:      "v0.5.0",
      revision: "c50383d91db34bbc8a2d916bffbd5f346ac41053"
  head "https://github.com/kkutsner/kgit.git", branch: "main"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_equal "kgit #{version}\n", shell_output("#{bin}/kgit --version")
  end
end
