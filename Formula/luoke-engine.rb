class LuokeEngine < Formula
  desc "On-device inference engine on MLX with an OpenAI-compatible server"
  homepage "https://github.com/luokelabs/luoke-engine"
  url "https://github.com/luokelabs/luoke-engine/releases/download/v0.1.11/luoke-engine-0.1.11-macos-arm64.tar.gz"
  sha256 "da1031883a10d2fb9b7b87b7d48297dec18555f4d9cd9dd16457f9c46e1c4fab"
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
