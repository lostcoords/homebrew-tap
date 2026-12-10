class Shirabe < Formula
  desc "Look up Japanese words and kanji with the Shirabe dictionary from the terminal"
  homepage "https://github.com/lostcoords/shirabe-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lostcoords/shirabe-cli/releases/download/v0.1.0/shirabe-aarch64-apple-darwin.tar.gz"
      sha256 "a7d953d90860e350fb3fb0a0590d6fba72f251c6f2bb0f0d2562f4b21badd228"
    end
    on_intel do
      url "https://github.com/lostcoords/shirabe-cli/releases/download/v0.1.0/shirabe-x86_64-apple-darwin.tar.gz"
      sha256 "ca61e226e57e34bf5ccf4622679cc142ad4eae04e9a4be67105f6d841da6c9b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lostcoords/shirabe-cli/releases/download/v0.1.0/shirabe-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e79cea89414b65193fdbc944c7b54bc9d716e0a96a72ec4114391663833715c0"
    end
    on_intel do
      url "https://github.com/lostcoords/shirabe-cli/releases/download/v0.1.0/shirabe-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43540f133d492456f3c5a840e0ce0a376ab6be29756106f6ef55696579ab6ec1"
    end
  end

  def install
    bin.install "shirabe"
    doc.install "MIT-LICENSE", "README.md"
  end

  test do
    assert_match "shirabe #{version}", shell_output("#{bin}/shirabe --version")
  end
end
