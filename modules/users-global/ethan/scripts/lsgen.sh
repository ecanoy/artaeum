lsgen() {
    local profile=/nix/var/nix/profiles/system
    local gen date time current label

    sudo nix-env -p "$profile" --list-generations |
    while read -r gen date time current; do
        label=$(cat "$profile-$gen-link/nixos-version" 2>/dev/null)
        printf "%4s %s %s %-50s %s\n" \
            "$gen" "$date" "$time" "$label" "$current"
    done
}
