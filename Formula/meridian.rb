# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.29.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.29.0/meridian_0.29.0_macOS_arm64.tar.gz"
      sha256 "710abfc9b325c2a34d55d7457d36cc9452555019647dd82b9eb24181cfa7cac8"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.29.0/meridian_0.29.0_macOS_amd64.tar.gz"
      sha256 "fdf522e8702bb00c5d4494fe297e956ac31288bd3054f828b041b36dfd2847ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.29.0/meridian_0.29.0_linux_arm64.tar.gz"
      sha256 "0eeb48bca9db6370e892eef148b198e1f60846d2344b9fe6ece28e1929fa068c"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.29.0/meridian_0.29.0_linux_amd64.tar.gz"
      sha256 "7b976faa65fb8c59b4d751a6bcced530a5f2eb487897faf6218952aaf9d2977b"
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
