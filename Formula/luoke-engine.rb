class LuokeEngine < Formula
  desc "On-device inference engine on MLX with an OpenAI-compatible server"
  homepage "https://github.com/luokelabs/luoke-engine"
  url "https://github.com/luokelabs/luoke-engine/releases/download/v0.1.11/luoke-engine-0.1.11-macos-arm64.tar.gz"
  version "0.1.11"
  sha256 "f59ec6c9caf5af6082c6199cf32c059e78688775fdff5d7715ab55b6ce7c89ef"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "luoke-engine"
    prefix.install "NOTICE", "THIRD-PARTY-PACKAGES.txt", "THIRD-PARTY-LICENSES.txt"
  end

  def caveats
    <<~EOS
      Luoke Engine needs macOS 26.2 or later.
      Getting started: https://github.com/luokelabs/luoke-engine/blob/main/docs/usage.md
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/luoke-engine --version")
  end
end
