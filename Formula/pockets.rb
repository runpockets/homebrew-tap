# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.5.5"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.5.5"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "7d6a597a9d286d118d045f0e1e2b1db2ec4ee054059341378cac1b9a2de23857"
    sha256 cellar: :any_skip_relocation, ventura:       "99b256d24ee21b6ebe91a3c45f5f7dc1d20ab54a7e01aff82331bb6aa4f6c2b6"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d9c2d81b2ef21bbd04e55612b9bfc7950a2b6094e863d1da0b932d8fc93bf5af"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "468bdf37cf0c8bda893ee6a1bf5eece808f29068dcefb6f7731c826ac4c283b5"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "b70cdde48c7e6628e1a310c407da21ac020015bb68d2d61dbe7642d25c3fc324"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "1503c4140e8074e7541412f286d32319979ae76d1784b365207e00f6590323f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae2803101e7c616c3032b75842fd769366134f9fdd1c0f7eeaa67858920251ca"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "38c35689023793f9e4d4b1fed7c684714a10dd7b34fde235b9c62d5b3ab22fd5"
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
