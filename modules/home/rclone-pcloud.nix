{ config, pkgs, username, lib, ... }:

{
  systemd.user.services.rclone-pcloud = {
    description = "rclone mount pCloud Drive";

    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];

    serviceConfig = {
      ConditionPathExists = "%h/.config/rclone/rclone.conf";

      Environment = [
        "PATH=/run/wrappers/bin:${lib.makeBinPath [ pkgs.coreutils ]}"
      ];

      ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p %h/pCloudDrive";

      ExecStart = ''
        ${pkgs.rclone}/bin/rclone mount pcloud: %h/pCloudDrive \
          --config=%h/.config/rclone/rclone.conf \
          --vfs-cache-mode writes \
          --vfs-cache-max-age 24h \
          --dir-cache-time 30s \
          --allow-other \
          --log-level INFO
      '';

      ExecStop = "/run/wrappers/bin/fusermount3 -u %h/pCloudDrive";

      Restart = "on-failure";
      RestartSec = 10;
    };
  };
}