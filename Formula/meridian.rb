# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.24.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.24.0/meridian_0.24.0_macOS_arm64.tar.gz"
      sha256 "67e82cf02c4303e853f03b7d5f65f7f85212f1cac8e18e6ac775e28f20365864"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.24.0/meridian_0.24.0_macOS_amd64.tar.gz"
      sha256 "20ec66241e42a5bcb890dfc546af55f99434ba53153a61c60e062e23608d8610"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.24.0/meridian_0.24.0_linux_arm64.tar.gz"
      sha256 "bc09caead96b998a1755877e91a2ad5ae2ec92c8a148b94f9cb53f6425528fa9"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.24.0/meridian_0.24.0_linux_amd64.tar.gz"
      sha256 "b1b3bac57bced396e545e01a350cf4f389d1d465ed2cba9101db3708884eab92"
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
