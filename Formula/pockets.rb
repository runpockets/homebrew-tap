# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.5.9"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.5.9"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "41108a588b745ca7f73893c1d5b120531a062eef961d51e83e74ab0c0441556a"
    sha256 cellar: :any_skip_relocation, ventura:       "2dac0ca4ead02730d5393727f533eb7b5640da964d62d2d287dc43cff815f053"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "ddd18a9426f0e8df34433da1573fcc35347b9fa0e3150684846638e95b6842cf"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "131319b4c27895f2104d96b9a2dfc4dd768dd6c7370d9ad57801c7beea9f4222"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "bf4a386db47b075a4004c1946067a8e71762201943aeb2843f8545dd79113ed0"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "4b48364726369018a2d53bb988616fa040efd771550cc5623ac2bd6fe4a5c71c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b8037767efe89f91740f351a1b5bef6f8520316be78672ad9c37d8790180d7d"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c4f4341c47f9643cf7156fc117a92f2efde757237368e9478c3cd64e9dc3126"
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
