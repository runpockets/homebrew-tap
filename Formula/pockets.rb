# Homebrew Formula for `github.com/runpockets/homebrew-tap` (Formula/pockets.rb).
# Installs `pockets` on macOS (and Linuxbrew) without forcing Podman when
# Docker or Podman Desktop is already installed.
class Pockets < Formula
  desc "Local-first home for personal self-hosted web apps"
  homepage "https://github.com/runpockets/pockets"
  version "0.9.1"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/runpockets/pockets/releases/download/v0.9.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "103e64e62f233877ee5572b479cc9d87dec67ca18cc00793d4ea48ed4d2d6fc1"
    sha256 cellar: :any_skip_relocation, ventura:       "b3a6b81b4b50985c6b73b2754e4e77b80fb6b220bc5edb7803f0ac2c6dc532c2"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "db67c985106b3919cb1621f813e08ae2c1d5b86f4be4494da1067841a71a0cda"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "19ceb2ae82aeccd4b96aabbfcc35e1fd495fb1f9f55c027bee33a849fa60b7f1"
  end

  on_macos do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "374e4cccd22ecaeccdf731f6de5f9a1e78c44a1e22a39546a036858fa1a7a2ef"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "06704fc02da99370a94693a3fedfd5262199f6f7a04d73efdb4a095aa94bb927"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c5cd9c2da4c78984cd66f91bc1f2eb25cada28f72f17d08a856b38e9e3b5f489"
    end
    on_intel do
      url "https://github.com/runpockets/pockets/releases/download/v#{version}/pockets-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f05b478a96dc21e696156728169aadc6224cdca32cddcc1268953cfebffd33b"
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
