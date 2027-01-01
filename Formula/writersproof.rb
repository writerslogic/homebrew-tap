class Writersproof < Formula
  desc "Cryptographic authorship witnessing CLI for writers and creators"
  homepage "https://writerslogic.com"
  version "2.0.8"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.8-aarch64-apple-darwin.tar.gz"
      sha256 "b903939a48aee074e6460ed8c7befa34f3412652eb2b962dbcc5ac207618e521"
    else
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.8-x86_64-apple-darwin.tar.gz"
      sha256 "b1acdb3dcb1c82975ea6a3f9e3b967687f4d2d30606fa45ed1ebe10a5305ec6a"
    end
  end

  # The engine and CLI both build for Linux (see release.yml / linux-packages.yml);
  # Homebrew requires a URL for every OS it audits a tap against regardless of which
  # OS actually runs `brew install`, so omitting this branch does not just skip
  # Linuxbrew support, it fails `brew tap` outright on macOS too ("invalid syntax in
  # tap!"), for every user, on every platform. R2 already serves these tarballs.
  on_linux do
    if Hardware::CPU.arm?
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f630d7db94a9ef79b2c1042a7919f38534cfe2b8bf326550732dd8a385b01586"
    else
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8fe49a1a3b2a82efb4d2fe96e8fea86b88084e484a93ade4377644e06a9afca"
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
