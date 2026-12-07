# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.6.1"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.6.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "e54bf0145351c96e8e760ddaaeb24d0cc7ac7b1eea31bb7e1e92fa9a534fb596"
    sha256 cellar: :any_skip_relocation, ventura:       "130b4f7e11210f725133e41c124b283e6f4d63f8f0ce31b937e5fdf4a9d012ea"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "2c141e03d6473bb1a80cb45655be272a42ae5f6dc20a743a4ab8faaace83d0a7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f8ce7cb77c2776bee0b30b86f70afd3e0d49113d1272b69f3b941a887534e5ab"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "bd7f44030af3d7db13e25e48e49157f92cd837862c92e87c6fe6d3e3640b3335"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "2e2424f182c1d018a623bb114d3622745be57795350010d8caeedef65d19999c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4357862983fe89d1f188acfa4f74ca52abcc2c6d2e6cb3950c91575bc031efb"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99613c7a6d6ee59da1063c03fa2bd8b2257bcaeaee57e6ca56068f28d3d95247"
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
