class Parcela < Formula
  desc "Run every checkout of a project at its own local HTTPS URL"
  homepage "https://parcela.run/docs/"
  license "AGPL-3.0-only"

  depends_on "caddy"

  on_macos do
    on_arm do
      url "https://github.com/lostcoords/parcela/releases/download/v0.11.0/parcela-aarch64-apple-darwin.tar.gz"
      sha256 "d829a4dcbd4e0f8e3f7c8a17358eb6ad96f9c3dac11204c4b59ce812beeec85f"
    end
    on_intel do
      url "https://github.com/lostcoords/parcela/releases/download/v0.11.0/parcela-x86_64-apple-darwin.tar.gz"
      sha256 "4d0a8a45bec81465c97cce5d1e03f33c08df585e0e885a4b5d08aa4e20fee14c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lostcoords/parcela/releases/download/v0.11.0/parcela-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eaf3752da905cbaac20dd0a63cc280268663daece10082a751fb1f80add87c2d"
    end
    on_intel do
      url "https://github.com/lostcoords/parcela/releases/download/v0.11.0/parcela-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81d6a2c685ed3f29218e405e1a5fbe3c013277c91eeeb943fa5c7df0005e8fb3"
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
