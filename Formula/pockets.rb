# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.7.8"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.7.8"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "6bdb96e16245a1a681310392d188697b7e9130625be109070ba7b656807af3cd"
    sha256 cellar: :any_skip_relocation, ventura:       "3a9b84d095c28c110df4da514cca0e421da5918d06dde14e2eadf58173d8010f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0ddbcb7b8d2865ded29ef6a666b862177420832f2a6bfc653a1839ca07def5f5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1de289764cef16b54a329d75fbe0a745586536ac9945a24b438eaf8432066e42"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "fa75647852893d077ed25f43b162a18ab3b05dce66fa06b230e5c8bceeb4884d"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "6e85e063c1eee7e5a3d3b966a75fba8e4ca1d76cc034f7de6895830385648699"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8dd988600982de8d555231563cb468303d1b5b8777429e23b0a532f82961fc29"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "46000a8aed4bc2b36f4792735e4db437b157a0c5e576c2bda079c01c0e10d1b1"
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
