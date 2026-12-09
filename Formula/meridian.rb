# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.30.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.30.0/meridian_0.30.0_macOS_arm64.tar.gz"
      sha256 "0a7f97093824935757bc123c0b9fa5e2ba53e9456112037bd0779fe5e3a25b6e"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.30.0/meridian_0.30.0_macOS_amd64.tar.gz"
      sha256 "716228cfd68b1b60712bffa60573a5b1b405762d18cfbc513cdfd8781dd22674"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.30.0/meridian_0.30.0_linux_arm64.tar.gz"
      sha256 "e5316d7fa3c33d81417efdcf2773bf5898795b0e20043920a42c283a2caf6dda"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.30.0/meridian_0.30.0_linux_amd64.tar.gz"
      sha256 "e5b593b61ca074bb4eec19cea8ebde763c152bed6afe313acb472197687a0a2f"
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
