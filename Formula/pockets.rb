# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.5.7"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.5.7"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "4dae515ddcdbc7fabed65bd2a083d30ff731febac71fb87412efed941d6e02d7"
    sha256 cellar: :any_skip_relocation, ventura:       "82f959060300cbbae15d81c8ef0b0404fe2dd79228c45a9790efc06c320bb5cc"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "7de3bba4d3320a9db2c14de7352a6a78e7ebd33073987b4bed8aeccb8601f658"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1aa81c1a3749f7a94de1b3414beb7e5d9aa69f7b71398e290a70439c6e868b4f"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "42d4c737c4eadacecf36b4b39c6517ce3d6bc1d8db3b66518c41265165875358"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "22872101113814e4db0c3ec31b16fe5999b4befef3f46d6632c2c4e22f122cd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f6e1a586dadb7a16aec7dccb55423492585149ea119f00db6d3e4754abed1c8"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "facf1efe63216b1a458e0687c20ae2af92dac6f5c2c46048ba5b5297005307c9"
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
