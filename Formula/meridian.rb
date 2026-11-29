# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.23.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.23.0/meridian_0.23.0_macOS_arm64.tar.gz"
      sha256 "9e9ceb787687599d60df3f5af342fecfdd0772f5867f1e2415cb4167630616e3"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.23.0/meridian_0.23.0_macOS_amd64.tar.gz"
      sha256 "a15b88fe5f22884b0cf4401e58cb9583a6db38e4d4dcd805ba7f989f5a667fe2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.23.0/meridian_0.23.0_linux_arm64.tar.gz"
      sha256 "2683d6327610373ccd4053f6a79f8e6723fae1621d81c23ac7925d0976a5e92e"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.23.0/meridian_0.23.0_linux_amd64.tar.gz"
      sha256 "fd6241b23d731ead9ee9bebbecdd75ae32e0fc24c4a8161b0382c5cf50bcc35c"
    end
  end

  def install
    bin.install "meridian", "meridiand"
  end

  def caveats
    <<~EOS
      meridiand needs a running Docker engine (Docker Desktop, OrbStack, or
      the Docker service). Start it in the background with:
        brew services start meridian
      Then open http://127.0.0.1:8080/ui/
    EOS
  end

  service do
    run [opt_bin/"meridiand", "--provider=docker"]
    # A service starts with a short PATH. Include the Homebrew prefix so
    # meridiand can find gh beside other tools installed the same way.
    environment_variables PATH: "#{HOMEBREW_PREFIX}/bin:#{HOMEBREW_PREFIX}/sbin:/usr/bin:/bin:/usr/sbin:/sbin"
    keep_alive true
    log_path var/"log/meridiand.log"
    error_log_path var/"log/meridiand.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/meridiand --version")
    assert_match version.to_s, shell_output("#{bin}/meridian --version")
  end
end
