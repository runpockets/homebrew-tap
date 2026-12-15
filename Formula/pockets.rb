# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.7.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "3b17b5ba9018e73b35b890f9d5cfde64d4e9f316af04aef8cd50a0f70f8f30fb"
    sha256 cellar: :any_skip_relocation, ventura:       "6d7d856d12d4b30d4b5974d5ccff49e60ca4128d51ba986730dcf03e343a7c57"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "d638fe5d1db7cab7be41462f275242c297071c571a5c6dcfc16ecf3325eff712"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0b152840adbb35d21ab10c6c7ce92cab12bb45d43ae742433a6d8a42e6cd4f15"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d7d34a09212fa5e76743d8570476704468ef43d0088101d879385990e9a3ae27"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "e060cb2ac6271d10256f662b0911291782b597662a424cb0a2cb225deb93e932"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55863e485dcc0f9de6add545987ac416d7449ed895ed8cfb00bc5e202552f86d"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9809efaab67d252be53bedb4a14a64653a67e4773fcc524f7695a0c04a8c865"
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
