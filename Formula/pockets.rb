# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.8.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.8.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "1744333f73c9f7bdefc75091e9705f24ce60a9b53e652f52adcdd133d1236d6c"
    sha256 cellar: :any_skip_relocation, ventura:       "81af41a77b5b709e0388db0c6cf2e211615755e0ae4be6b0ace6a7e004d1526c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a91ae941b8aa1835ec9d5456cb55a5d0ee31cb48d71a5e4eb849038250c9e13b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "950f49898183483ff2561062eb180682e0005ffe51039f4f9fd1991371030e21"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "a33385803107c90f8737537e47da08a8a6295ceef443a88211a4a4693368e726"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "5a7701809309659efa280c02a416d139072bf7e7f6eacd3b04353ab6e4fc3095"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba7b3d2dcbc78975807cbf59559f4bff19bdf9bd1cc8565b8976936b61e0f639"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd9c175870a96370ed6489218e668fb3b60e0eda6e9a891079089cff35ae8609"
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
