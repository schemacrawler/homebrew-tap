# Generated with JReleaser 1.28.0-SNAPSHOT at 2026-12-09T02:31:41.546411Z

class Schemacrawler < Formula
  desc "Free database schema discovery and comprehension tool"
  homepage "https://www.schemacrawler.com/"
  url "https://github.com/schemacrawler/SchemaCrawler-Installers/releases/download/v18.0.5/schemacrawler-18.0.5-bin.zip"
  version "18.0.5"
  sha256 "4a330c80354193d03e008a8217f38d79657349d2269770dc0379ec1bf4c69dc2"
  license "EPL-1.0"

  depends_on "openjdk@17"

  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/schemacrawler.sh" => "schemacrawler"
  end

  test do
    output = shell_output("#{bin}/schemacrawler --version")
    assert_match "18.0.5", output
  end
end
