# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.5.1"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.5.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "8446d0f3f1eb77eb8595ac56fc165199c87e5cd7a0fc96e23f82c8e06f021eb2"
    sha256 cellar: :any_skip_relocation, ventura:       "a61035828fcb196f16e4bf836d5ce767212f171a00e52c776e5fd4cf4deda4c2"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "265f895ca9f492245aff8b1f5a3054340ac1489ae3eb8f6c48b7c093dae9f6a2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "83b0b6c434d597cb926bf639f9415c4811fbea242ad4d0d11dd6265587ffb20a"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0817f178981d87e3ee712855dcc36d116aece840fd327265ff6d215b8f7bb77d"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "e6be9a3a6ec22a525cde76e5f3e2c09abf51bc5298aad1b9c5c21de26de3c0c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b6394931672b049d520a6a62425ed6ad065e55041e550cc10d0ce4d80af9ded1"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "02042734b4a53fe1a5badcb00fc3f0cb235f8834b6b0951aabab6e93cfe12427"
    end
  end

  def install
    bin.install "pockets"
  end

  service do
    run [opt_bin/"pockets", "serve"]
    keep_alive true
    environment_variables PATH: std_service_path_env
    log_path var/"log/pockets.log"
    error_log_path var/"log/pockets.log"
  end

  def caveats
    <<~EOS
      Pockets works with either Podman (recommended default) or Docker.
      If neither container engine is installed yet, install Podman:
        brew install podman

      To verify your runtime setup and keep Pockets running in the background:
        pockets doctor --bootstrap
        brew services start pockets
        pockets open

      After opening once in your browser, bookmark http://pockets.localhost:18786/
      (or use Safari "Add to Dock" / Chrome "Install App").

      To uninstall Pockets later (and optionally remove its data and Podman):
        pockets uninstall
    EOS
  end

  test do
    assert_match "pockets #{version}", shell_output("#{bin}/pockets --version")
  end
end
