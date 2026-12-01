# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.25.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.25.0/meridian_0.25.0_macOS_arm64.tar.gz"
      sha256 "9db683166d2232332ebc51bfb7e68b87b2417ee450245bcd826346d276559b4d"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.25.0/meridian_0.25.0_macOS_amd64.tar.gz"
      sha256 "6ebe6d4406b98d0dc1cccb6fb230d9eec797ee79ff1e185798458f37a070201d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.25.0/meridian_0.25.0_linux_arm64.tar.gz"
      sha256 "c2dbb57ad099211b9da91bbd59ae8c5a457ceb1e2cc7f5373d42d0707e677c87"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.25.0/meridian_0.25.0_linux_amd64.tar.gz"
      sha256 "79260e3aaec070a57aa4dbb36129c5444070eb3331f34f9807d69fc4bf71b4d4"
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
