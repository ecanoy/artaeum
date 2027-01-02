#   Purpose
#       Swaps the CAPS and ESC key mapping.
#   Consumes:
#       n/a
#   Exposes:
#       flake.nixosModules.swap-caps-esc -> flake-parts

{...}: {
  flake.nixosModules.swap-caps-esc = {...}: {
    services.udev.extraHwdb = ''
      evdev:atkbd:*
        KEYBOARD_KEY_3a=esc
        KEYBOARD_KEY_01=capslock
    '';
  };
}
