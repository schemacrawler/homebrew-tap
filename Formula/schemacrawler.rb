# Generated with JReleaser 1.28.0-SNAPSHOT at 2026-12-20T06:03:19.2352093Z

class Schemacrawler < Formula
  desc "Free database schema discovery and comprehension tool"
  homepage "https://www.schemacrawler.com/"
  url "https://github.com/schemacrawler/SchemaCrawler-Installers/releases/download/v18.1.0/schemacrawler-18.1.0-bin.zip"
  version "18.1.0"
  sha256 "ee71cebae2a8c2fe765e2e0aba2f622e2422565b9d006b139c8045b5f3944e9f"
  license "EPL-1.0"

  depends_on "openjdk@25"

  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/schemacrawler.sh" => "schemacrawler"
  end

  test do
    output = shell_output("#{bin}/schemacrawler --version")
    assert_match "18.1.0", output
  end
end
