# Generated from the candidate archive; do not publish before release approval.
class Aiseeu < Formula
  desc "Local-first AI and software engineering intelligence"
  homepage "https://github.com/geomichelon/AISEEU"
  url "https://github.com/geomichelon/AISEEU/releases/download/v0.1.0-alpha.2/aiseeu-0.1.0-alpha.2-aarch64-apple-darwin.tar.gz"
  version "0.1.0-alpha.2"
  sha256 "c860b8fc97af0a2953d05bb67b5e255397cdc3d5fe6d260d44dceadb76dfd60a"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "aiseeu"
    doc.install "LICENSE", "CANDIDATE.md", "BUILD-INFO.json", "SBOM.cdx.json", "THIRD-PARTY-NOTICES.txt", "NATIVE-LINKAGE.txt", "NOTICE-REVIEW.json"
  end

  test do
    assert_equal "aiseeu #{version}", shell_output("#{bin}/aiseeu --version").strip
    assert_match "synthetic fixture only", shell_output("#{bin}/aiseeu demo")
  end
end
