# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.26.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.2/meridian_0.26.2_macOS_arm64.tar.gz"
      sha256 "5bb43dfcf9ff0624121fc48532343826152f986fdae2770a964eb6a553c7f48d"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.2/meridian_0.26.2_macOS_amd64.tar.gz"
      sha256 "edf35c4060001b31d46446420f0c7c3205068135176527fc290c2643db4b5d35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.2/meridian_0.26.2_linux_arm64.tar.gz"
      sha256 "743703b762cb1d9158d84324f5b73b153cbbb897369d5bb4a5a9f86e60fc181b"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.2/meridian_0.26.2_linux_amd64.tar.gz"
      sha256 "651b73e9df68dd42d4ff4e1f88f324f3517632e90f4bad63dcdd8b4e7a1a3555"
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
