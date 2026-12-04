# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.27.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.2/meridian_0.27.2_macOS_arm64.tar.gz"
      sha256 "ba2c83296a006bcf1128934aeda331ee5436c8c031d4e9f98407c6442d58bd33"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.2/meridian_0.27.2_macOS_amd64.tar.gz"
      sha256 "6ce7c8739f1a45945cff118b66ce068136b5d2d4cbf6f0dcda9c57c789fa2c83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.2/meridian_0.27.2_linux_arm64.tar.gz"
      sha256 "02d238d912175bc7b1f6e763eb5377f3e9e14dcb06fdcd9ef5af3987df90a1be"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.2/meridian_0.27.2_linux_amd64.tar.gz"
      sha256 "6ffdb374dc1f8169ae2e82a1c052d57f7eb9013c460509cb82d19c31e52ddc53"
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
