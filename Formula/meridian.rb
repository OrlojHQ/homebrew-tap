# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.27.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.0/meridian_0.27.0_macOS_arm64.tar.gz"
      sha256 "eef1c2baa5e21eec4570d80211895977356b02d45ed37c4bd3b6caa4a616a764"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.0/meridian_0.27.0_macOS_amd64.tar.gz"
      sha256 "fd2bb1335b600c796f3bb5bea15d9ed533ebe59b73113b1875bde2355dbf07ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.0/meridian_0.27.0_linux_arm64.tar.gz"
      sha256 "487b6713d18d31c9b36308ba4c9b3e8da2b314f5ecb4792c8857d1121bf24158"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.0/meridian_0.27.0_linux_amd64.tar.gz"
      sha256 "4a789a320121b7f2ebd604e799b17cdb776b6a7c6150db023c763ace652e441f"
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
