# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.6.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.6.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "0316f939def5c1175a1af98894f3722573c0fc2e596a59ff0d16a2fdd68a63af"
    sha256 cellar: :any_skip_relocation, ventura:       "873f92c137a5f977609739ed4ac4591a9ad653c0b91a6abf26766e3b76576681"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "9877b350ef18253760378d3982ff9565c4f82c3e0c245af7f102b115a10def3c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "35e14a1305d2792c94ae7ecf5f8443afae7c7a4d4a828966a6dd5fffa1c1b824"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "eb5634798b7c02fa5e090342df22156252f17969a9ee6888134eba872a92e9c3"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "d0d5dc2c55c56e38e5d5233525944e40254f095de48fc26793985ccfa598e1da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a732c1aee93f7ebd303d9ad0be7ec17b96fa159f18179aeae5d7d4441e0fb524"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "674677ef03eb2ef6fe64644d60d54dd007e3612f810e1c08f08f66804f03f9d8"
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
