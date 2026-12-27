# Generated with JReleaser 1.27.0 at 2026-12-27T15:51:57.3929575Z

class Schemacrawler < Formula
  desc "Free database schema discovery and comprehension tool"
  homepage "https://www.schemacrawler.com/"
  url "https://github.com/schemacrawler/SchemaCrawler-Installers/releases/download/v18.1.1/schemacrawler-18.1.1-bin.zip"
  version "18.1.1"
  sha256 "bfa26ef09bdb2ddf6bf55e6457b86965639c598c500f72ac3b6f6262ffbec579"
  license "EPL-2.0"

  depends_on "openjdk@25"

  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/schemacrawler.sh" => "schemacrawler"
  end

  test do
    output = shell_output("#{bin}/schemacrawler --version")
    assert_match "18.1.1", output
  end
end
