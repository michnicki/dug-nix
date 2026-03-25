# dug-nix

A Nix flake for [dug](https://git.unfrl.com/Unfrl/dug), a powerful global DNS propagation checker.

## Usage

### Run directly

You can run `dug` directly without installing it using:

```bash
nix run codeberg.org/tmichnicki/dug-nix
```

### Build

To build the package:

```bash
nix build codeberg.org/tmichnicki/dug-nix
```

The binary will be available at `./result/bin/dug`.

### Add to your NixOS configuration or Flake

Add it to your `inputs`:

```nix
{
  inputs = {
    dug-nix.url = "codeberg.org/tmichnicki/dug-nix";
  };
}
```

Then include it in your system packages:

```nix
{ inputs, ... }: {
  environment.systemPackages = [
    inputs.dug-nix.packages.${system}.default
  ];
}
```

## Development

To enter a development shell with the required .NET SDK:

```bash
nix develop
```

## License

This project is licensed under the MIT License - see the [flake.nix](flake.nix) for details.
