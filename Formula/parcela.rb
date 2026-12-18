class Parcela < Formula
  desc "Run every checkout of a project at its own local HTTPS URL"
  homepage "https://parcela.run/docs/"
  license "AGPL-3.0-only"

  depends_on "caddy"

  on_macos do
    on_arm do
      url "https://github.com/lostcoords/parcela/releases/download/v0.12.0/parcela-aarch64-apple-darwin.tar.gz"
      sha256 "5865178446c033f914959920a433a22d64daf7f716cf8e8066758f3b7743324b"
    end
    on_intel do
      url "https://github.com/lostcoords/parcela/releases/download/v0.12.0/parcela-x86_64-apple-darwin.tar.gz"
      sha256 "326510ae3701d40a998fe65a5df3f5cd2119b0f5407a9375d11ad26f36652dd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lostcoords/parcela/releases/download/v0.12.0/parcela-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c60d440c8abd95284e023b04075c6789f2b03dbcdb2f645c87f66787853dca3"
    end
    on_intel do
      url "https://github.com/lostcoords/parcela/releases/download/v0.12.0/parcela-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8641d525a1dd55a30c7cc3f6444e487c0767a47551c0a3f2f3b9041be394a34e"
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
