# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.6.4"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.6.4"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "fdbe3548bb12baeeaf0d047e1142333dd91b8dda263ef2f54c25e3865f3dc5d4"
    sha256 cellar: :any_skip_relocation, ventura:       "6f663125c7b1e9ade9cd074184ee06659dea3d3b34304833ef9be4a47c9bec67"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "43ae230ea9e8601e62c6b3b1e3c37440d996ba9da9965cea40f4034d38bbd151"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d972835218ec05f8a7ad7678e3755369c71433ac6cc11620049cc8a8220dd3fb"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "19f0fc23b7f60f3bf6fd368b13ce0a18b7047fec7f90e2b8a5c3f54dee8adbeb"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "458075daf805c6cd168e3124bd14661eda8d5c55e8729fcb650236c860253557"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1cbf0261a780196ac5aee80ef4d5adf26873a2a31f57d3f03a64b208bc8369f0"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a77d18eb21fc2727d62d0a16aee773b999c198c1a1dbffe17ebf7954283313c"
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
