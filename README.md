# 1) Description
Flake-based NixOS configuration using the dendritic pattern.


# 2) Installation
The disks must first be partitioned and root mounted prior to build.

## 2.1) For new machines
1. Clone the repo: `$ git clone https://github.com/ecanoy/artaeum.git`
2. Generate the hardware configuration: `$ sudo nixos-generate-config --root /mnt --show-hardware-config > modules/hosts/<host-name>/_hardware.nix`
3. Add a new host configuration under `artaeum/modules/hosts` and import the new `_hardware.nix`.
4. Commit the changes under an experimental branch.
5. Install from the newly-committed repository: `$ sudo nixos-install --flake <local repo directory>#<host-name>`

## 2.2) For machines already modeled by Artaeum
1. ~~Install directly from GitHub: `$ sudo nixos-install --flake github:ecanoy/artaeum#<host-name>`~~

Filesystems are currently hardcoded into the auto-generated `_hardware.nix` files. Installation directly from GitHub is not yet recommended.
Use the method for new machines.

# 3) Rebuilding
1. Rebuild directly from GitHub: `$ sudo nixos-rebuild switch --flake github:ecanoy/artaeum#<host-name>`


# 4) Project Management Workflow
kanban is used for managing the project, described by the kanban.json file.
