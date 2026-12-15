# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.7.2"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.7.2"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "70defe807101f1aefd2e0a6c1781fefa26b7f33de974fe7ed0fc18d4057ff282"
    sha256 cellar: :any_skip_relocation, ventura:       "9a1f669bdd999d21951b25fbc06426860284ac0fff66e2f3b92187fb6d04708e"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d0865dc6a4403e9022f2b569a11fbb6fe48f9b5cf3954035b7c58c67a1c3453b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "68f2576e523f67cc3f46612cc039058d1dd3f55a0d9d135a822cf288bd20a551"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "29ed3c1a39717e1730437e839f3211ffe46220dff3f331f482714be6037ec4b7"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "d9e78c49bcd48d10917c3450559ee71337b5c37b070ef564d4daf0bd014cc1ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75b02f745e8e196e5f7ef782cb0459851bc5f3b1e26bb9485749b333008a9ffb"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc470d5ec34cfb68e6da6603f1a524ebc53188004dbe8fe9adcab7982592e4fa"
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
