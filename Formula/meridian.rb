# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.26.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.1/meridian_0.26.1_macOS_arm64.tar.gz"
      sha256 "10fb49a4623fa9019b9a807de5e99fc279d9f6261cd3a08419e150dac05cb83d"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.1/meridian_0.26.1_macOS_amd64.tar.gz"
      sha256 "6a2919cae1870602fc705ca43113cc44b4aa9d07e67d31524f0e162343254932"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.1/meridian_0.26.1_linux_arm64.tar.gz"
      sha256 "9d943a30e097ceaf5e1f8bb3b97aa3e74ba17ceeb00b88f7233aa6f145df5047"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.1/meridian_0.26.1_linux_amd64.tar.gz"
      sha256 "11a1a3976401ee7330d400bd14a92e7ab91a8f05231ab341d7f170e2eab6abc9"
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
