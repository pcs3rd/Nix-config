{ inputs, outputs, lib, pkgs, ... }:{
  environment.systemPackages = with pkgs; [
    python313Packages.meshtastic
    wsjtx
    fldigi
    hamlib
    # soundmodem  # removed from nixpkgs (unmaintained, gtk2); direwolf covers AX.25 soundcard modem
    direwolf
    flrig
    js8call
    digiham
		firefox
    pat
		minicom
    qlog
    contact
    nanovna-saver
  ];
}