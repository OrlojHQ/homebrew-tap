# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.24.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.24.1/meridian_0.24.1_macOS_arm64.tar.gz"
      sha256 "5aec001c47bd613a96b1805f91dd89bac3d319361fdfdc7653c81a55552ae7b2"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.24.1/meridian_0.24.1_macOS_amd64.tar.gz"
      sha256 "61faddb58d594618816a3f2e0b3ee4020a965670cc2fffc47c0b38b6d96cadbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.24.1/meridian_0.24.1_linux_arm64.tar.gz"
      sha256 "65ee22fd5d9ba85269d522f727556c8d35208a23fd50c728eed5b7888646ce66"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.24.1/meridian_0.24.1_linux_amd64.tar.gz"
      sha256 "ec8f5bb0e0a913bebdbe2c96dd96bef4e9d4dd6c76a2b9c1dc15984cca34a0a0"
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
