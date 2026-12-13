{ pkgs ? import <nixpkgs> {} }: pkgs.mkShell {
  shellHook = ''
    PROJECT_DIR="$PWD"

    echo -e "\n\nbuild (to build and start the container)"
    build() (
      cd "$PROJECT_DIR" || exit 1
      sudo nixos-container destroy sandbox
      sudo nixos-container create sandbox --flake .#sandbox &&
      sudo nixos-container start sandbox
    )

    echo "enter"
    enter() (
      cd "$PROJECT_DIR" || exit 1
      TERM=xterm-256color sudo nixos-container root-login sandbox
    )

    echo "destroy"
    destroy() (
      sudo nixos-container destroy sandbox
    )

    select_vm_host() {
      if [ "$#" -gt 1 ]; then
        echo "Expected at most one host name." >&2
        return 1
      fi
      vm_host="''${1-sandbox}"
      case "$vm_host" in
        ""|*[!a-zA-Z0-9_-]*)
        echo "Invalid VM host name." >&2
        return 1
        ;;
      esac

      VM_DIR="$PROJECT_DIR/.$vm_host-vm"
    }

    lockvm() {
      cd "$PROJECT_DIR" || exit 1
      exec 9< . || return 1
      flock -n 9 || { echo "A VM command is already running." >&2; return 1; }
    }

    echo "buildvm"
    buildvm() (
      select_vm_host "$@" || exit 1
      lockvm || exit 1
      mkdir -p -- "$VM_DIR" || exit 1
      nix build --out-link "$VM_DIR/result" \
        .#nixosConfigurations.$vm_host.config.system.build.vm
    )

    echo "bootvm"
    bootvm() (
      select_vm_host "$@" || exit 1
      lockvm || exit 1
      set -- "$VM_DIR"/result/bin/run-*-vm
      if [ "$#" -ne 1 ] || [ ! -x "$1" ]; then
        echo "Run buildvm $vm_host first." >&2
        exit 1
      fi
      NIX_DISK_IMAGE="$VM_DIR/disk.qcow2" NIX_EFI_VARS="$VM_DIR/efi-vars.fd" "$1"
    )

    echo "destroyvm"
    destroyvm() (
      select_vm_host "$@" || exit 1
      lockvm || exit 1
      [ -d "$VM_DIR" ] || exit 0
      rm -f -- "$VM_DIR/result" "$VM_DIR/disk.qcow2" "$VM_DIR/efi-vars.fd" &&
        rmdir -- "$VM_DIR"
    )

    trap 'sudo nixos-container destroy sandbox || { echo "Container destruction failed" >&2; exit 1; }' EXIT
  '';
}
