# .dotfiles

My personal NixOS configuration and dotfiles.

A declarative Linux setup built around NixOS, Niri and Doom Emacs, with a focus on simplicity, modularity and a practical daily workflow.

## System

| Component | Technology |
|---|---|
| Operating System | NixOS |
| Package Management | Nix Flakes |
| Package Channel | nixpkgs unstable |
| Architecture | x86_64-linux |
| Window Manager | Niri |
| Status Bar | Waybar |
| Editor | Doom Emacs |
| Network Management | NetworkManager |
| VPN | WireGuard via NetworkManager |

## Features

- Declarative system configuration using NixOS and Flakes
- Modular Niri configuration using KDL
- Customized Waybar configuration with additional scripts
- Doom Emacs configuration
- Laptop power management
- NetworkManager integration for Wi-Fi and WireGuard
- Development environment for everyday programming

## Repository Structure

```text
.dotfiles/
├── configuration.nix
├── flake.nix
├── flake.lock
├── .gitignore
├── README.md
└── dotfiles/
    ├── emacs/
    │   └── doom/
    │       ├── config.el
    │       ├── init.el
    │       └── packages.el
    ├── niri/
    │   ├── config.kdl
    │   └── config.d/
    │       ├── 10-input-and-cursor.kdl
    │       ├── 20-layout-and-overview.kdl
    │       ├── 30-window-rules.kdl
    │       ├── 40-environment.kdl
    │       ├── 50-startup.kdl
    │       ├── 60-animations.kdl
    │       ├── 70-binds.kdl
    │       ├── 80-layer-rules.kdl
    │       └── 90-user-extra.kdl
    └── waybar/
        ├── config.jsonc
        ├── style.css
        └── scripts/
            ├── mic-status.sh
            └── power-profile.sh
```

## Installation

### 1. Install NixOS

Install NixOS with your preferred partition layout.

### 2. Clone the repository

```bash
git clone https://github.com/leftoutofsuicidesquad/.dotfiles.git
cd .dotfiles
```

### 3. Generate hardware configuration

Generate a hardware configuration for your machine:

```bash
sudo nixos-generate-config
```

Make sure your generated `hardware-configuration.nix` is available in the NixOS configuration directory.

### 4. Adapt the configuration

Review `configuration.nix` and adjust:

- Username and user-specific settings
- Hardware configuration
- Boot configuration
- Network configuration
- Installed packages

### 5. Apply the NixOS configuration

```bash
sudo nixos-rebuild switch --flake .#nixos
```

### 6. Install dotfiles

The configurations in `dotfiles/` can be copied or linked to their respective locations:

| Repository path | Target |
|---|---|
| `dotfiles/niri/` | `~/.config/niri/` |
| `dotfiles/waybar/` | `~/.config/waybar/` |
| `dotfiles/emacs/doom/` | `~/.config/doom/` |

Review the configurations before applying them.

## Security and Privacy

Machine-specific configuration and secrets are intentionally excluded from this repository.

The following files are not tracked:

- `hardware-configuration.nix`
- `wireguard.nix`
- `wireguard.nix.backup`

Private keys, passwords, credentials and other sensitive information should never be committed.

## License

MIT License
