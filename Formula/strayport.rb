class Strayport < Formula
  desc "Find the dev servers you forgot about"
  homepage "https://github.com/PhonePyae/strayport"
  url "https://github.com/PhonePyae/strayport/releases/download/v0.1.0/strayport-macos-universal.tar.gz"
  sha256 "c4bcc95ccc8025fc0354469e50a1859baad679bb62ea1c8054eb17eec0bbc1bb"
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
