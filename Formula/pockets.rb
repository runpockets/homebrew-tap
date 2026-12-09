# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.6.3"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.6.3"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "3482643853fd3712cdaff74f8244f1c0f12a72f528b069e9f7a76a9b2c27044d"
    sha256 cellar: :any_skip_relocation, ventura:       "25aa3bc95514c7f44e46eafb44abc5de8222343b5df580f69541841aa38d0f8c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8b318e5bde7c616b87dc7fca6f6d2b755c39cbb806945e75341e3a2f55c60926"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ed1c60989a16179ac83edc27679766d81496f7014d0cc1e459f8e12334ddaad1"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "c200d96e21069a9148ca395d9b184882b9bf22fbbb5504543dbc6808296dc1ef"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "896ef80529590eec6d7934cafcf7beef66cdf686132b290cee8fc5214083b712"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ac2d09db617f6d624c22d047835aad1688faefd8846f897d7325310ccf95372"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e39b8143b02fd9f4bd46d7f33d63ea9dbe1c8c96e42abc3c5aec0eb7308a8cf"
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
