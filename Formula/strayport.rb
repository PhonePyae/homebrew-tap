class Strayport < Formula
  desc "Find the dev servers you forgot about"
  homepage "https://github.com/PhonePyae/strayport"
  url "https://github.com/PhonePyae/strayport/releases/download/v0.4.0/strayport-macos-universal.tar.gz"
  sha256 "69dddc5d95d47e6b4a322d75b20173b2eaa0acc557a90373433bc2c535099e74"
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
