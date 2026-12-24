# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.9.2"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.9.2"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "fad0d12333fdcae25d1382a43640ec935cb5b07a030427b725ded081bce097f4"
    sha256 cellar: :any_skip_relocation, ventura:       "e2513a07446fcec833d3fdc1984ca66e0b772fb88c1749f6c2b7bcced9113c35"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "5ba274a424bbfa9a257af3d7297a9dd4886cdbfea327f21751a0b322ef3526e9"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "36eb6a561da6372047ca3fed1d28cb9c9e2a1863a4ada8ce579a5863fe9e3c1f"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "fbf172442320641fbe06b08071f8b7b6fc24585854daa3d4272459a15928d3d4"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "81e5310385bbd3fbbcbe5f1248e847963b9263e55f5452aa5ca0a6b1e38834ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6269f6703ecea2ace076a1e4754bc22ef5f1ff7167cefa4e2d51b6ddd5c0063b"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0ac5798718d30ce25163eb583e33f07e2ce9614ef504e694d7e9ae775b1e0ec"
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
