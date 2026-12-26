# Experimental source-build channel; the signed/attested release channel is separate.
class AiseeuAlpha < Formula
  desc "Experimental AISeeU Community (source build)"
  homepage "https://github.com/geomichelon/AISEEU"
  url "https://github.com/geomichelon/AISEEU.git",
      revision: "ffd04a8aaefb4b88b767c99f1e71f28ab6e7e1e7"
  version "0.1.0-alpha.5"
  license "Apache-2.0"

  keg_only "the experimental build must not replace the public AISeeU Cask"

  depends_on arch: :arm64
  depends_on macos: :sequoia
  depends_on "rust" => :build

  def install
    ENV.prepend_path "PATH", Formula["rust"].opt_bin
    ENV["MACOSX_DEPLOYMENT_TARGET"] = "15.0"
    system Formula["rust"].opt_bin/"cargo", "build", "--locked", "--release", "-p", "aiseeu-cli"
    bin.install "target/release/aiseeu"
    doc.install "LICENSE", "docs/development/CANDIDATE.md"
  end

  test do
    assert_equal "aiseeu #{version}", shell_output("#{bin}/aiseeu --version").strip
    assert_match "synthetic fixture only", shell_output("#{bin}/aiseeu demo")
  end
end
