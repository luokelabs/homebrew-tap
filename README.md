# Luoke Labs Homebrew tap

```sh
brew install luokelabs/tap/luoke-engine
```

| Formula | What it installs |
|---|---|
| `luoke-engine` | The [Luoke Engine](https://github.com/luokelabs/luoke-engine) command-line executable: an on-device inference engine on MLX with an OpenAI-compatible server. Apple silicon, macOS 26.2 or later. |

Then `luoke-engine --version`, and see the engine's [usage guide](https://github.com/luokelabs/luoke-engine/blob/main/docs/usage.md) to start serving a model.

The menu bar app is not in this tap yet; download `LuokeEngine-<version>.app.zip` from the engine's [releases](https://github.com/luokelabs/luoke-engine/releases).

The formula installs the executable published with each release; it does not build from source. A workflow in this repository moves it to the latest release within the hour (`./bump.sh` does the same by hand).
