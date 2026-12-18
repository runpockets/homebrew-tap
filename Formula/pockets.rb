# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.7.6"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.7.6"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "f172b8a35b2f15b8bf116f975ed94714e69bc21920621d66bba052289c64bf04"
    sha256 cellar: :any_skip_relocation, ventura:       "7a704d9dfdfe3b6fb0f14d6c01348b75b89b0360e213731963fbef6f789a858c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "bd1f4c409fdaee5caf51f50b6d6b80ed171abca108afe6ef66d6a269dc4b50ee"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "6257e9c815b25c82c46712398dd8d20d0f1f60cfff9c3a2ba8cbb65a734b719f"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "65f56e43c3555c7a1a96b86f987132e93242aa0d7d210a3e2d7779d838096cac"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "96331407afe6b0748d59d19e2d11c18482c2bb3492c05f0443a70ea9b54f15d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06c0efcac4de4a0024c050d3be301ded1a8c0b2524802d6859ce4fc287efb8a7"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e22dd6e7a50aa3049d9ff41d136cf098f666f5d50a4edf98d36ca68657a0d5de"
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
