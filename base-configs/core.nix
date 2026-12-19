{ outputs, inputs, lib, config, pkgs, options, modulesPath, ... }:{
  security.polkit.enable = true;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true; # if not already enabled
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  # JACK apps: run them through `pw-jack <app>` (replaces the deprecated pipewire jack.enable)
  environment.systemPackages = [ pkgs.pipewire.jack ];
  users.users = {
    operator = {
      isNormalUser = true;
      home = "/home/operator";
      description  = "operator user";
      uid = 1000; 
      extraGroups = [ "wheel" "docker" "networkmanager" "storage" ]; 
      password = "";
    };
  };
  security.sudo.wheelNeedsPassword = false;
  system.stateVersion = "25.05";
  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

}

