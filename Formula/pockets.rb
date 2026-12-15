# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.7.1"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.7.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "521d6be30337462a57f04de5eab3acb8753c61c5ef346f2bad64e4aed047e6a7"
    sha256 cellar: :any_skip_relocation, ventura:       "3e375cbd2742e0b7001951eb4b617b4e1c0a6fb9977968cc992472e09b16fe18"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "476b905d267047970fd3b54a1d1b7b6ff17d34aa1ed5f09a8ce388d287239ae2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c6ad11185d652d0e6c577802c65bb908d5fbc04b58c7be7b4b13f362f5abb6ca"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "e08258ab5d4d97bc0743feb4fedef9fd2214990b010ebe91816eabad2bd22952"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "326b2e9f567a18a7059e41ebf80ddf5bd089cede069a9cf251cd2badccc2d616"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d1aea63422cdc5dfbce85e4240a61f414a27bb8d444e6647f398d62268ebdae"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "323334d58d39ae6101f4114752c6c1f6d86b5ec5029554c12ea65490d47348b8"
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
