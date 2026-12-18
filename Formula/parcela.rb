class Parcela < Formula
  desc "Run every checkout of a project at its own local HTTPS URL"
  homepage "https://parcela.run/docs/"
  license "AGPL-3.0-only"

  depends_on "caddy"

  on_macos do
    on_arm do
      url "https://github.com/lostcoords/parcela/releases/download/v0.13.0/parcela-aarch64-apple-darwin.tar.gz"
      sha256 "f1c89f6fdb4b8e23819cd10a35bd0d30b262d102b97f6a91ea9477588b686647"
    end
    on_intel do
      url "https://github.com/lostcoords/parcela/releases/download/v0.13.0/parcela-x86_64-apple-darwin.tar.gz"
      sha256 "13162f9f5063a6d0c42c4740f2ad23f2c8e12d78dd35c2535dd5e9e825825ac4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lostcoords/parcela/releases/download/v0.13.0/parcela-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d0a63dc1a328e301140d50054520b403e746abd057bc2fef28a65d0131fcff0"
    end
    on_intel do
      url "https://github.com/lostcoords/parcela/releases/download/v0.13.0/parcela-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5629006cb5662fb7331ab999816e9aed27e60e67c871a0fb70330ff6db8886b2"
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
