# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.5.8"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.5.8"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "cfdb46f0b480467139d8a2db1f243e9bca48965d8905263dbfb32f53ba8d9037"
    sha256 cellar: :any_skip_relocation, ventura:       "e55ba29adcc9cec7b8533a63c4f1fe3ecdc117a6791a9747e71d48c011681f6b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "362550b6d521e5dddb4d626a114759ecd924ab6e19e481b12422bdae38265050"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "20c69eb11b809d2ef76489605b9ee6c745ed2d8060e84d5984b0eb21dfddd7a9"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "edb2e2a6f8461a2b2db35c54f4aafb2bd6095e8c415efb5cd54c72913e3d0a46"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "0ed667e99458aeb8a92ca0e95f4d76734805bcdecab55f09c384bacc84a3faae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3508a3501e5bf7edab1959677fba59f96f309b8947f1b87bb13f1421d0a0864b"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6d36fecd462becb76f0b800078424eeeff58dfb9d24e98517b80f25c7b900317"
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
