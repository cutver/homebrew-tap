# Cutver Homebrew Tap

Official [Homebrew](https://brew.sh) tap for [Cutver](https://cutver.dev). Ships the plugin-enabled `cutver` CLI (with WebAssembly plugin runtime) and the sibling `cutver-mcp` stdio server.

## Install

### Recommended (Single Command)

Installing via the fully-qualified formula name automatically trusts and installs it:

```bash
brew install cutver/tap/cutver
```

### Manual Tap (Homebrew 6.0+)

If you add the tap separately, Homebrew requires explicit trust to load third-party formulae:

```bash
brew tap cutver/tap
brew trust cutver/tap
brew install cutver
```

## Verify

```bash
cutver --version
cutver-mcp --version
```

## Maintenance

Formulae are updated automatically on stable releases by the [`cutver/cutver`](https://github.com/cutver/cutver) release pipeline.
