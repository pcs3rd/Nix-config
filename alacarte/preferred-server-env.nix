{ inputs, outputs, lib, pkgs, ... }:{
  i18n.defaultLocale = "en_US.UTF-8";
  environment.variables = {
    "EDITOR" = "nano";
  };
  nixpkgs.config.allowUnfree = true;
  services.davfs2.enable = true;
  documentation.enable = false; # documentation of packages
  documentation.nixos.enable = false; # nixos documentation
  documentation.man.enable = false; # manual pages and the man command
  documentation.info.enable = false; # info pages and the info command
  documentation.doc.enable = false; # documentation distributed in packages' /share/doc
  nix.settings.auto-optimise-store = true;
  system.autoUpgrade.enable = true;
  system.autoUpgrade.allowReboot = false;
  services.devmon.enable = true; # I want to auto-mount disks.
  services.gvfs.enable = true; 
  services.udisks2.enable = true;
  services.envfs.enable = true;
  programs.fuse.userAllowOther = true;


  services.chrony = {
    enable = true;
    enableNTS = true;
    servers = [ "time.cloudflare.com" ];
  };

    networking.firewall = {
        enable = false;
        allowedTCPPorts = [ 80 443 22 23 9981 9982 ];
        # allowedUDPPortRanges = [
        #    { from = 4000; to = 4007; }
        #    { from = 8000; to = 8010; }
        #];
    };
    networking.firewall.trustedInterfaces = [ "tailscale0" ]; # Trust tailscale0
    nix.settings.allowed-users = [ "@wheel" ];
    security.auditd.enable = true;
    security.audit.enable = true;
    security.audit.rules = [
        "-a exit,always -F arch=b64 -S execve"
    ];
    security.sudo.execWheelOnly = true;
    environment.defaultPackages = lib.mkForce [
        pkgs.bash
        pkgs.git
        pkgs.nix
        pkgs.nano
        pkgs.tmux
        pkgs.htop
        pkgs.mtm
        pkgs.smartmontools
        pkgs.lazydocker
        pkgs.systemctl-tui
        pkgs.nfs-utils
        pkgs.openiscsi
        pkgs.btop
        pkgs.gfs2-utils
        pkgs.talosctl
    ];
    services.openssh = {
        ports = [99 ];
        enable = true;
        allowSFTP = true; # Don't set this if you need sftp
        settings = {
          PermitRootLogin = "prohibit-password";
          PasswordAuthentication = true;
          KbdInteractiveAuthentication = false;
        };
        extraConfig = ''
        AllowTcpForwarding yes
        X11Forwarding no
        AllowAgentForwarding no
        AllowStreamLocalForwarding no
        #AuthenticationMethods publickey
        '';
    };

users.motd = "See Github:pcs3rd/nix-config for further information. ";
}
