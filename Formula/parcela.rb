class Parcela < Formula
  desc "Run every checkout of a project at its own local HTTPS URL"
  homepage "https://parcela.run/docs/"
  license "AGPL-3.0-only"

  depends_on "caddy"

  on_macos do
    on_arm do
      url "https://github.com/lostcoords/parcela/releases/download/v0.14.0/parcela-aarch64-apple-darwin.tar.gz"
      sha256 "41bb8e1072682ba9a1c28963728bafca90fbc542d27ccedc05f32d93423ae5d1"
    end
    on_intel do
      url "https://github.com/lostcoords/parcela/releases/download/v0.14.0/parcela-x86_64-apple-darwin.tar.gz"
      sha256 "0cbc4bdd925772d4d2ee2a408de4ae736709005406d936965370cf324f424347"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lostcoords/parcela/releases/download/v0.14.0/parcela-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0fe049d719dbf75e588c72468de41daec3f745f6a371d5cbc37c26b41c0fb713"
    end
    on_intel do
      url "https://github.com/lostcoords/parcela/releases/download/v0.14.0/parcela-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "779aa3d0b685e4cb27da5c09a9caa499a3d18bcd92b3b3eaed9a3136c3c446ab"
    end
  end

  def install
    bin.install "parcela"
    doc.install "LICENSE", "COPYRIGHT", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match "parcela #{version}", shell_output("#{bin}/parcela --version")
  end
end
