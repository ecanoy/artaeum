swgen() {
    if [[ $# -ne 1 ]]; then
        echo "Usage: swgen <generation>" >&2
        return 1
    else
        sudo nix-env -p /nix/var/nix/profiles/system --switch-generation "$1" &&
            sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch
    fi
}
