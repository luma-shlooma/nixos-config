{ config, lib, pkgs, ... }:
with lib;
let
  # This module's config options
  cfg = config.modules.ckan;
in
{
  # Options
  options.modules.ckan.enable = mkEnableOption "CKAN KSP Mod Manager";

  # Config
  config = mkIf cfg.enable {

    environment.systemPackages = with pkgs; [
      ckan
    ];

  };
}
