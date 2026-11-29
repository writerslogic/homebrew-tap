class Writersproof < Formula
  desc "Cryptographic authorship witnessing CLI for writers and creators"
  homepage "https://writerslogic.com"
  version "2.0.4"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.4-aarch64-apple-darwin.tar.gz"
      sha256 "43064dd7b3c9484b4d1b32cc2dde82f1be3b71e1fe78c9af958f50574577af3d"
    else
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.4-x86_64-apple-darwin.tar.gz"
      sha256 "328f3215b69468148ba8ce7b3e5f622e17445a5f1faa2b9bc7e2e2937377acc0"
    end
  end

  # The engine and CLI both build for Linux (see release.yml / linux-packages.yml);
  # Homebrew requires a URL for every OS it audits a tap against regardless of which
  # OS actually runs `brew install`, so omitting this branch does not just skip
  # Linuxbrew support, it fails `brew tap` outright on macOS too ("invalid syntax in
  # tap!"), for every user, on every platform. R2 already serves these tarballs.
  on_linux do
    if Hardware::CPU.arm?
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d2d778040c3e2ee14814bb4747ad2ae7bdd71ffe510da55a8b05c096fc9d6f9"
    else
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8099dfec048de373dee26e0593c96133a573ab64cde4b957213ac6b52ffcdd79"
    end
  end

  def install
    bin.install "writersproof-cli"
    bin.install "writerslogic-native-messaging-host" if File.exist?("writerslogic-native-messaging-host")
  end

  def caveats
    <<~EOS
      To get started:

        1. Initialize WritersProof:
           writersproof-cli init

        2. Calibrate VDF for your machine:
           writersproof-cli calibrate

        3. Create your first checkpoint:
           writersproof-cli commit your-document.md -m "Initial draft"

      For more information, see:
        https://writerslogic.com
    EOS
  end

  test do
    assert_match "writersproof-cli", shell_output("#{bin}/writersproof-cli --version")
  end
end
