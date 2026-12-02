{ config, lib, ... }:

{
  imports = [
    ./tokyo-night.nix
    ./nord.nix
  ];

  options.myModules.konsole = {
    enable = lib.mkEnableOption "Aktifkan konfigurasi modular Konsole";

    schemes = lib.mkOption {
      type = lib.types.listOf (lib.types.enum [ "tokyo-night" "nord" ]);
      default = [ "tokyo-night" ];
      description = "Daftar color scheme Konsole yang akan dipasang";
    };
  };
}
