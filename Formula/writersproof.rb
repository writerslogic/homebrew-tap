class Writersproof < Formula
  desc "Cryptographic authorship witnessing CLI for writers and creators"
  homepage "https://writerslogic.com"
  version "2.0.3"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.3-aarch64-apple-darwin.tar.gz"
      sha256 "d7a3de373452dac187c0cf9d6761d5b788b00c6c95141e8c773311be13a69b8d"
    else
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.3-x86_64-apple-darwin.tar.gz"
      sha256 "741fd67338df011ee68bf6b457756670dc5334f2be8c16569c6bb0b60b3df39e"
    end
  end

  # The engine and CLI both build for Linux (see release.yml / linux-packages.yml);
  # Homebrew requires a URL for every OS it audits a tap against regardless of which
  # OS actually runs `brew install`, so omitting this branch does not just skip
  # Linuxbrew support, it fails `brew tap` outright on macOS too ("invalid syntax in
  # tap!"), for every user, on every platform. R2 already serves these tarballs.
  on_linux do
    if Hardware::CPU.arm?
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63871adab88580476ac064ffb863529e7bd3e443618bb3a37478a9052c3e5ac1"
    else
      url "https://updates.writerslogic.com/cli/writersproof-cli-v2.0.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e92ec18e120392fd68d4f049b3991bcb1ce64bd5dc9668860086a87bf3f89a3"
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
