{...}: {
  flake.nixosModules.network-drive = {
    boot.supportedFilesystems = [ "cifs" ];
    fileSystems."/mnt/nas" = {
      device = "//192.168.0.146/HomeShare";
      fsType = "cifs";
      options = [
        "username=Faams"
        "password=01101001xXx"
        "noauto"
        "nofail"
        "x-systemd.automount"
      ];
    };
  };
}
