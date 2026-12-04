# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.27.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.1/meridian_0.27.1_macOS_arm64.tar.gz"
      sha256 "fc6485457779d6a40f69f4bb51d62c4cefde6b8411132f6bf6e069cbf6916291"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.1/meridian_0.27.1_macOS_amd64.tar.gz"
      sha256 "be6888a5c4dd3b9623d19f4edf6c85d71704f07c8a519bb0e9304b41b4b30299"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.1/meridian_0.27.1_linux_arm64.tar.gz"
      sha256 "411d6fe169c386afcb4c2a2e347f0682fafcfb27deaea4e3c43cb33e05a66a0a"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.1/meridian_0.27.1_linux_amd64.tar.gz"
      sha256 "0678ef5cb3696bcabd0090f13b118e33157eee2cb00195b61ff59a790b1f351d"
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
