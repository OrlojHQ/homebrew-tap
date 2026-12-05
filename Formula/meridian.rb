# typed: false
# frozen_string_literal: true

# Generated from deploy/homebrew/meridian.rb.tmpl in OrlojHQ/meridian by
# scripts/render-homebrew-formula.sh. Do not edit; changes are overwritten on
# the next release.
class Meridian < Formula
  desc "Self-hosted cloud agents in disposable Docker workspaces"
  homepage "https://github.com/OrlojHQ/meridian"
  version "0.27.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.3/meridian_0.27.3_macOS_arm64.tar.gz"
      sha256 "d56ccc2f0aaa97297f1a1796a1bd9a5e532f050f6360d09edfbf53bd49dea77e"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.3/meridian_0.27.3_macOS_amd64.tar.gz"
      sha256 "600c3e3466cf7ab0b238cf67971ab6c69cd74367eb2cfac399f604e493307cb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.3/meridian_0.27.3_linux_arm64.tar.gz"
      sha256 "7ae7614b4348adea38b32a7020adb4d725e33013188101ea4750563ca7c3a2d4"
    end
    on_intel do
      url "https://github.com/OrlojHQ/meridian/releases/download/v0.27.3/meridian_0.27.3_linux_amd64.tar.gz"
      sha256 "3a30e53f941bfc728087bc5a9bebd69b4e175d7bbf997564dbf92fd8abdc461f"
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
