class Strayport < Formula
  desc "Find the dev servers you forgot about"
  homepage "https://github.com/PhonePyae/strayport"
  url "https://github.com/PhonePyae/strayport/releases/download/v0.3.0/strayport-macos-universal.tar.gz"
  sha256 "9120cbfd6e6ae95f9933e6d4fbe8fc652eb4061f81fdd41593323d92621790b0"
  license "MIT"

  depends_on :macos

  def install
    bin.install "strayport"
    bin.install_symlink "strayport" => "stray"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/strayport --version")
    assert_match version.to_s, shell_output("#{bin}/stray --version")
  end
end
