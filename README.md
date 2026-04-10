# allium-cli-flake

Nix flake for the [Allium CLI](https://github.com/juxt/allium-tools) — a tool for checking, parsing, and generating test plans from Allium specification files.

## Usage

Run directly:

```sh
nix run github:Munksgaard/allium-cli-flake -- check myfile.allium
```

Add as a flake input:

```nix
{
  inputs.allium.url = "github:Munksgaard/allium-cli-flake";
}
```

## Available commands

- `allium check <file.allium>... | <directory>` — validate Allium files
- `allium parse <file.allium>` — output AST as JSON
- `allium plan <file.allium>` — generate a test plan as JSON
- `allium model <file.allium>` — generate code model as JSON
