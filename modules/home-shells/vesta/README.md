# The Vesta Desktop Environment
## Visual End Result

The following Wayland layers are composed. Quickshell is used to compose all layers other than the application windows which is handled by Hyprland.

    Session Lock (not yet implemented)
    Overlay
        Hideaway Terminal
    Top
        Status Bar
    Compositor
        Hyprland
    Bottom
        Fetch Animation
    Background
        Wallpaper


## User Experience

Vesta is designed to bring the extensive nixpkgs repository to the lay user.
It allows for a declarative baseline configuration following Artaeum, but also
a familiar, GUI-centric, imperative desktop experience most people are used to.
It aims to provide the benefits of declarative configuration without requiring
the user learn how to work with such a system from the beginning; it also
anticipates the user may eventually desire to manage NixOS the traditional,
manual way and provides them an easy transition by providing the ability to
export their configuration as a flake.

Vesta retains declarative control under the hood, allowing for trivial reproducibility
and ability to roll back after changes causing unforeseen consequences. Vesta prohibits
removing all generations greater than 30 days old if available to ensure the user always
has a stable generation to fall back to.

How it would feel to the user:
- Install an application -> Click Install.
- Change a setting -> Toggle a switch.
- Remove an application -> Click Uninstall.
- Undo a change -> Restore a previous generation.
- Reset the desktop -> Clear selected overrides.
- Move to another computer -> Import their saved configuration (install from custom ISO).

To entertain curiosity, a View Nix button should be available by each setting to show
how the option translates to Nix.

## Requirements

Vesta should:
- Have its baseline configuration declared by Artaeum.
- Allow for mouse-centric navigation of the shell.
- Provide a GUI configuration app, providing the ability to override Artaeum defaults.
- Provide the ability for different environment configurations for different users.
- Provide the ability to snapshot config state into a generation, versioning it with behind the scenes.
- Make generation names obvious and easily available to the user in the configuration app and the GRUB menu.
- Provide the ability to export any configuration generation as a self-contained flake directory containing pinned inputs and human-readable Nix modules.
- Exported configurations shall be independently buildable without requiring Artaeum's module structure or configuration conventions.
- Provide the ability to reset the system to a previous generation.

Backup Generation Policy:
- The original Artaeum baseline is the protected default backup generation.
- Users may designate any generation at least 30 days old as their backup.
- The designated backup is protected against deletion and garbage collection.
- A backup can only be replaced by another eligable generation or the original baseline.
- The backup generation is clearly identified in both GRUB and Vesta's configuration application.
- Allow removal of the original Artaeum baseline once a replacement backup has been set, with an explicit warning strongly discouraging its removal.
