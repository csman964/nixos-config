{ config, pkgs, lib, ... }:

{
    # Enable power-profiles-daemon: powers the "Power Mode" section
    # of GNOME Settings (Balanced / Performance / Power Saver)
    services.power-profiles-daemon.enable = true;

    # Intel thermal + CPU frequency management, prevents thermal
    # throttling when running in performance mode on battery
    services.thermald.enable = true;

    # Pin the power mode to "performance" at boot
    systemd.services.set-power-profile = {
        description = "Set power profile to performance";
        wantedBy = [ "multi-user.target" ];
        after = [ "power-profiles-daemon.service" ];
        wants = [ "power-profiles-daemon.service" ];
        serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
            ExecStart = "${pkgs.power-profiles-daemon}/bin/powerprofilesctl set performance";
        };
    };
}