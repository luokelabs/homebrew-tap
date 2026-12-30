class LuokeEngine < Formula
  desc "On-device inference engine on MLX with an OpenAI-compatible server"
  homepage "https://github.com/luokelabs/luoke-engine"
  url "https://github.com/luokelabs/luoke-engine/releases/download/v0.1.10/luoke-engine-0.1.10-macos-arm64.tar.gz"
  version "0.1.10"
  sha256 "4bb18d98c4014d07d0a0b27e606cc946bc1022675940f2eacf0fd6302dc2fe23"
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
