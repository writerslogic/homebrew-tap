class Writersproof < Formula
  desc "Cryptographic authorship witnessing CLI for writers and creators"
  homepage "https://writerslogic.com"
  version "2.0.5"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.5-aarch64-apple-darwin.tar.gz"
      sha256 "5f75a893c3126e869a82698ec98b96c27f82c9e3db939f6a2e586f8c9c5f0184"
    else
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.5-x86_64-apple-darwin.tar.gz"
      sha256 "036412770b7b347c99084a31ffc155c11467682c5c53d517377513cfc199f70a"
    end
  end

  # The engine and CLI both build for Linux (see release.yml / linux-packages.yml);
  # Homebrew requires a URL for every OS it audits a tap against regardless of which
  # OS actually runs `brew install`, so omitting this branch does not just skip
  # Linuxbrew support, it fails `brew tap` outright on macOS too ("invalid syntax in
  # tap!"), for every user, on every platform. R2 already serves these tarballs.
  on_linux do
    if Hardware::CPU.arm?
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "94b2a637e4b7eeba466c248f8f941b9a3cba09ef46ce75bce1d8030a4768f4d6"
    else
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6aa78193b685e03d47628b45b2e85e22f341d395c9dd453968daed89ed7a610f"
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
