# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.5.2"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.5.2"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "97a1db96df3d5d945b4e3e1b170284cbe5e5dd7cc5aa145b621c57ecf9764263"
    sha256 cellar: :any_skip_relocation, ventura:       "e70c75fc69b3fb401623060ffdc1a4a42daabcdac9dfb94060e35a8551e82032"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "650399840faba1d05898c752f30088fcb87f2c880d912ad02144cb262d693700"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "9f405232d04c619349386f778c26aed8e71ae24a642004332b33696f83346fe1"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "af1044157fbef0ae65f4d3ce53ad9d4247b59a0a0786f871ccb437b5942caf49"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "4bad27f2793d84700d40da30ac0f6a045e06632e3458554b469fff24c2749948"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d7ddb815722c42126730d67374b81008d2d1137039863f0a5e5107b25a44ff2"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a71d57e5f5e9359406a05792a3439ed61c75f5ff6af79a2bacadc17103c1d1f"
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
