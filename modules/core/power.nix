{ config, pkgs, lib, ... }:

{
    # Enable power-profiles-daemon: powers the "Power Mode" section
    # of GNOME Settings (Balanced / Performance / Power Saver)
    services.power-profiles-daemon.enable = true;

    # Intel thermal + CPU frequency management, prevents thermal
    # throttling when running in performance mode on battery
    services.thermald.enable = true;
}