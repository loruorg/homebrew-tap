# Homebrew packages from loru.org

## EmuFleet

```sh
brew tap loruorg/tap
brew trust loruorg/tap
brew install --cask loruorg/tap/emufleet
```

[EmuFleet](https://github.com/loruorg/emufleet) installs the Android SDK and
runs Android virtual devices from one window. `emufleet --help` is its command
line, and `emufleet-mcp` its MCP server for AI clients.

A workflow checks the latest EmuFleet release every 3 hours and updates
`Casks/emufleet.rb`. EmuFleet also updates itself.

## mcpd

```sh
brew tap loruorg/tap
brew trust loruorg/tap
brew install loruorg/tap/mcpd
brew services start mcpd
```

[mcpd](https://mcpd.sh) records what AI agents do: each prompt, tool call and
answer, with its time and cost. `brew services` keeps it running at
<http://localhost:4317>. A workflow checks the latest release every 3 hours, and
tests the new formula on macOS and Linux before it commits it.
