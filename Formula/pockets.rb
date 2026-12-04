# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.5.4"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.5.4"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "1f4f78dc63f7bac3314f2ce114543facd93b323946b29c7871ca03588a255127"
    sha256 cellar: :any_skip_relocation, ventura:       "3e16d5c0b80969a7134a5adbe8a900c8688a0c107284193e7045d95532c55f42"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0212d84376f1e59fa98f841480d1bc741ad8b05af5fb71f010819e7a582d62a3"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3eac474567f89f4ef304aa820f5e4bd385f864e1bd3dabe3d82c6968c2490757"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "9712420eb2103292be0f28a08f18994236fe7e24a2f7b9f9f109930cbb4f9816"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "05d4067c80f9c7f98d17a4a67d06648557caf7db89cef1ae1131d48dd351602c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ca49f6e182e5e60939e00f7a443c0a5120398ef34df3de998094d3b52b25d2b"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c5416c4e329e0ac334557988791bcae9c2d4de93425c7eec549e0674d98ce20e"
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
