# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.26.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.0/meridian_0.26.0_macOS_arm64.tar.gz"
      sha256 "fc3dee59007e8ac7f17b4704e4387a921857e553b7dc0b645ec342baf306d039"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.0/meridian_0.26.0_macOS_amd64.tar.gz"
      sha256 "f098ad59d6d7d476f411266325377713de9ae770f25118e2c70563e4b10c01f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.0/meridian_0.26.0_linux_arm64.tar.gz"
      sha256 "18bfd260102060341439449236b1445add299c2acf2f51aa5057741aa9cd13c0"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.26.0/meridian_0.26.0_linux_amd64.tar.gz"
      sha256 "fe8c73a0ff116d696724566cf4fbbc703a85616e1e723291e53a2142b7f776e4"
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
