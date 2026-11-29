# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.22.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.22.0/meridian_0.22.0_macOS_arm64.tar.gz"
      sha256 "eba90dafcfabe9ca2fa8792f9b31d42659c19ff19b45fca510ce385869514fe4"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.22.0/meridian_0.22.0_macOS_amd64.tar.gz"
      sha256 "c2d67b84eef39f2ea32ff7b313586f15628d96281c7ec6ca31b1360b387873ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.22.0/meridian_0.22.0_linux_arm64.tar.gz"
      sha256 "e074936664104016e6a6f0fcc5e1ee4340da86a2b795acc551101f0e8a76c52e"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.22.0/meridian_0.22.0_linux_amd64.tar.gz"
      sha256 "997177988ac489b0689585636e2ed5f3c355a014a7224159e830af637e03a2d1"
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
