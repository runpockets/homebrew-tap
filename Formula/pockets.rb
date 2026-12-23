# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.9.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.9.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "cdb51f4b9bc1067a5910f894d854998ffe9c43385e361b74bdf17774c929ffff"
    sha256 cellar: :any_skip_relocation, ventura:       "8bc59db5e0f0e96ee89d34e9ec89db8b65a6bac47f75a6b09d51ce78dc486f2b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "4995fbd121520e5b590fe66952d7a61df62b227ba63bc867e68aa135f35dcdef"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ab1e7cf9aa144269c945b1a38cb949dc633f4bbbda91e970f1900c701fc66e70"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "817da55e0cf6dc181e5502c3387d379734f1b444bfd2cda4d45d2f2d6aef07ca"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "d2f321436e71d3d422a27cc3c3125a5e98b53dccb8b72620a119245cafa23e6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "130de50884ba3b29c4218461cd2348129fbc7752150c43fd588a3626eb816e1f"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e861c3a17ab99c6f96bf20c9a356f2badf915bbe750bbcef61eb5b976286cd50"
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
