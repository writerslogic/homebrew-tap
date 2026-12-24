class Writersproof < Formula
  desc "Cryptographic authorship witnessing CLI for writers and creators"
  homepage "https://writerslogic.com"
  version "2.0.7"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.7-aarch64-apple-darwin.tar.gz"
      sha256 "6585539e3796de1912708baafa2250cc8fa67c0a658542c3789e5c872273461b"
    else
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.7-x86_64-apple-darwin.tar.gz"
      sha256 "59186ea97794b15a080425b206a2634eadb8a9d52fefff50c3d3b6035a1a709e"
    end
  end

  # The engine and CLI both build for Linux (see release.yml / linux-packages.yml);
  # Homebrew requires a URL for every OS it audits a tap against regardless of which
  # OS actually runs `brew install`, so omitting this branch does not just skip
  # Linuxbrew support, it fails `brew tap` outright on macOS too ("invalid syntax in
  # tap!"), for every user, on every platform. R2 already serves these tarballs.
  on_linux do
    if Hardware::CPU.arm?
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2816e1c2294716d180bd0cfa92fe5b7014f490b8f3e4607ce1b8db739592b49d"
    else
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c715142249f663a66469ace855da9788cb6973909fb6b996c5e3d86a1b27f470"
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
