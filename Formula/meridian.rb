# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.28.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.28.0/meridian_0.28.0_macOS_arm64.tar.gz"
      sha256 "6a784cab4bef15ddbce17c4f57abab0be3629da5db547962936ad75c84810bb5"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.28.0/meridian_0.28.0_macOS_amd64.tar.gz"
      sha256 "2d3f746a63442e08da6369233d761b567a3c40d4f3e7a788e16f896c50945acd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.28.0/meridian_0.28.0_linux_arm64.tar.gz"
      sha256 "a820b8dfa6fb2e87065fea9aaca7d1037ac4a11c6ff90b82a7f2359bfd0a9a9a"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.28.0/meridian_0.28.0_linux_amd64.tar.gz"
      sha256 "c065d7a87230f085f19502eff489076a489c995d83ad9a6371d16c2a66dbdb4c"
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
