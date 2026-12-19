# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.7.7"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.7.7"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "3fee9fa199b6e0d6f51a35eccc736e17e76006bf2d66d8dbf223944461b980f9"
    sha256 cellar: :any_skip_relocation, ventura:       "e13d8e1a44605c42a431ed1f7ce5b7225b59c9cddd3fa30e4599f73fe7ecdea8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8c7855827dbf0ca0ed37def78344af25916b18c34d5b727b90cafd9813724dd4"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1e1e975d6188381b17f080120a9c21dcbafe54c5d2c3ebbf2ad127ac9bde23a5"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "93150bc03110ecdb588a63ca8f25e719b57b05a4155b3cd741879dd9f5d62f1f"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "3561330764576bafac347b3a5fe8c51cdf6cd0bb7ef06c05345bdc03e7ea6303"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3700287cdf0999574bec6fda3705b8463d9b0741466fa0160dc0419fb92176a4"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f6d7bbe9a6f47ed8a843f055c99bc7c1062955cfc188acb61ccdf5195a0ce60"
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
