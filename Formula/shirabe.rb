class Shirabe < Formula
  desc "Look up Japanese words and kanji with the Shirabe dictionary from the terminal"
  homepage "https://github.com/lostcoords/shirabe-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lostcoords/shirabe-cli/releases/download/v0.1.1/shirabe-aarch64-apple-darwin.tar.gz"
      sha256 "366e5c348d100c7272297820416d235028d2e2bda6786333e4897c82dc120eb3"
    end
    on_intel do
      url "https://github.com/lostcoords/shirabe-cli/releases/download/v0.1.1/shirabe-x86_64-apple-darwin.tar.gz"
      sha256 "0b5139982d56547944d2cb23deb0794fcecd8d8c2a877b0a997c35654aa84178"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lostcoords/shirabe-cli/releases/download/v0.1.1/shirabe-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2cff4ecfd49d9acda8360e6423e1179c31381f182bc8516d3b293cf68859b55e"
    end
    on_intel do
      url "https://github.com/lostcoords/shirabe-cli/releases/download/v0.1.1/shirabe-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "518f6a77fd4eca0b79a792e71902766e587572bba24691ab68a14103c21929dc"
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
