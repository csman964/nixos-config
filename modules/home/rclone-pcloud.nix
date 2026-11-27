{ config, pkgs, username, lib, ... }:

{
  home.packages = with pkgs; [
    rclone
    fuse3
  ];

  systemd.user.services.rclone-pcloud = {
    Unit = {
      Description = "rclone mount pCloud Drive";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
    Service = {
      # Démarre seulement si le remote est déjà configuré
      ConditionPathExists = "%h/.config/rclone/rclone.conf";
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