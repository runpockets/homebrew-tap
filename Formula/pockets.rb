# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.5.6"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.5.6"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "ec92be1e44db4f9cab78ecb7f0fd64bd277ecdc51012b867102d88d20bbf4017"
    sha256 cellar: :any_skip_relocation, ventura:       "a7dd78db60987f91ed8ea82af1da3479ddaccde335dec7c35b42aed940e70f26"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "e13bb5962bdcabbc2bc3493eeadbb5ae9273baeb866aed8ac69ac318d8e5511b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "74cb02233f19c161ecd3f30be647de1fc64a61ff627085fd5937ae0756c410f5"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "87f676bd78fe1eee3117bc294713dad456c1400ec899c809112bced4bf881b4e"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "7e188dbfc629a1080b8b03da2ff1c9cbf483ed253acb63a268992e5d56d31349"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "27e667a669f812e6994c6230f9e9cd391a7d334b23ec45f475542e70b38bcea7"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4542aef32a580ce6c10b11c8735a6315f8c9c1bde39379a4e854c88cbb44551"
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
