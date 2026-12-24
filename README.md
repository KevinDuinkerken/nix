# Nix Configuration

My personal declarative infrastructure and system configuration,
built with Nix, NixOS, Home Manager, and the Dendritic Pattern.

This repository is an ongoing project focused on reproducibility,
modularity, security, and maintainability.

## Architecture

- Nix Flakes
- Flake Parts
- Import Tree
- Dendritic Pattern
- Home Manager
- NixOS Unstable

## Systems

| Host | Operating System | Purpose | Status |
| --- | --- | --- | --- |
| Workstation | NixOS | Personal workstation | Active |
| MacBook | macOS / nix-darwin | Mobile workstation | Planned |
| Homelab | NixOS | Self-hosted infrastructure | Planned |

## Workstation

| Component | Software |
| --- | --- |
| Compositor | Hyprland |
| Display Manager | greetd + ReGreet |
| Terminal | Alacritty |
| Shell | Zsh |
| Prompt | Starship |
| Multiplexer | tmux |
| Editor | Neovim |
| Application Launcher | Fuzzel |
| Status Bar | Waybar |
| Notifications | Mako |
| Screen Locker | Hyprlock |
| Idle Management | Hypridle |
| Wallpaper | Hyprpaper |
| Audio | PipeWire |
| Networking | systemd-networkd |
| DNS Resolution | systemd-resolved |
| Browser | Firefox |
| Password Manager | 1Password |
| Theme | Catppuccin Mocha |

## Security

The workstation configuration includes:

- Secure Boot through Lanzaboote
- Signed Unified Kernel Images
- nftables firewall
- Kernel hardening
- Linux Audit Framework
- AppArmor infrastructure
- Wheel-restricted sudo access
- Nix build sandboxing
- SSH authentication and commit signing through 1Password

Private keys and credentials are managed outside this repository.

## Repository Structure

```text
.
├── flake.nix
├── flake.lock
└── modules
    ├── boot
    ├── core
    ├── desktop
    ├── hardware
    ├── hosts
    ├── localization
    ├── networking
    ├── profiles
    ├── programs
    ├── security
    ├── services
    ├── themes
    └── users
```

Modules are automatically discovered through Import Tree
and composed using Flake Parts.

Host configurations select the modules required for each system.

## Usage

Build the workstation configuration without activating it:

```sh
nix build \
  .#nixosConfigurations.workstation-test.config.system.build.toplevel \
  --no-link
```

Temporarily activate the configuration:

```sh
sudo nixos-rebuild test --flake .#workstation-test
```

Activate the configuration persistently:

```sh
sudo nixos-rebuild switch --flake .#workstation-test
```

> This configuration is tailored to my personal hardware and environment.
> Review hardware settings, user configuration, SSH settings, and Secure Boot
> requirements before using it on another machine.

## Roadmap

- [x] Declarative NixOS workstation
- [x] Dendritic module architecture
- [x] Home Manager integration
- [x] Themed Hyprland desktop
- [x] Secure Boot
- [x] Signed Git commits
- [ ] Declarative development environments
- [ ] Automated configuration validation
- [ ] nix-darwin integration
- [ ] NixOS homelab infrastructure
- [ ] Secrets management

## Author

Kevin Duinkerken

## License

This repository is licensed under the [MIT License](LICENSE).
