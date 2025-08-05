# CRUSH.md

## Build & Run

- `export NIXPKGS_ALLOW_UNFREE=1` - Allow NixOS to fetch and run crush CLI
- `nix develop --impure` - Enter dev shell with crush CLI
- `crush --help` - Show available commands

## Test Commands

- `crush test` - Run all tests
- `crush test <pattern>` - Run matching tests

## Code Style

- **Language**: Go (from flake config)
- **Formatting**: Use `gofmt` (auto-applied)
- **Imports**: Standard library first, then third-party, then local
- **Naming**: CamelCase for exports, lowercase for internals
- **Error Handling**: Always check errors, use `fmt.Errorf` with context
- **Types**: Define interfaces for dependencies, concrete types for data

## Project Structure

- CLI tool built with Go
- Uses Nix flakes for reproducible builds
- Configuration via environment variables from sops
