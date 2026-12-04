# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.5.3"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.5.3"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "90f3e4a93534bf44d7f4d50b7f046fda8fbf517e6523d9b1ccb9b7f8b56c76e8"
    sha256 cellar: :any_skip_relocation, ventura:       "9890bd1dacd1f51dfc9d2253fd797161e7cc6a3cb4f90c76ffd88b39720afca2"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "def73079fb25a0c81eab5ff5e758ce3096611e2901632f84cad0cb0c15239dc8"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "139d1a761c9ac35a908ac40dffa6ef76aeae3742ba984649078bfd8a4b5593a1"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "7d3d7939c9a93ce7347b24f7bd532c6001bb08ff71194d9451218ed360d82fb2"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "1d47c75fab4ae8dab9856f202f71c9e266191dc6a026f5601bb8882627ae4364"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1b5adb6d467051741573ba981bd82cb05085d6935c38ca19e656a3c6aa6d4ee"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5bbc21276b0446566a25a0046a446286aa8e0be1b80f3f20e883ed46e93bb648"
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

      Running headless on a Mac mini or accessing from another device?
      Enable private Tailscale HTTPS access and print a sign-in link:
        pockets tailscale on

      To uninstall Pockets later (and optionally remove its data and Podman):
        pockets uninstall
    EOS
  end

  test do
    assert_match "pockets #{version}", shell_output("#{bin}/pockets --version")
  end
end
