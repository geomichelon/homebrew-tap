cask "aiseeu" do
  version "0.1.0-alpha.2"
  sha256 "c860b8fc97af0a2953d05bb67b5e255397cdc3d5fe6d260d44dceadb76dfd60a"

  url "https://github.com/geomichelon/AISEEU/releases/download/v#{version}/aiseeu-#{version}-aarch64-apple-darwin.tar.gz"
  name "AISeeU"
  desc "Local-first AI and software engineering intelligence"
  homepage "https://github.com/geomichelon/AISEEU"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "aiseeu-#{version}-aarch64-apple-darwin/aiseeu"
end
