

{ config, lib, pkgs, ... }:

{
  imports = [ ../hardware-configuration.nix ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.networkmanager = {
    enable = true;
  };

  #networking.wireless.enable = true; commented out to prevent clashes with network manager
  nixpkgs.config.allowUnfree = true;

  programs.firejail.enable = true; 

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  programs.nix-ld.enable = true;
  programs.nm-applet = {
    enable = true;
    indicator = true;
  };
  
  services.openssh= {
     enable = true;
     settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
     };
  };
  #appimages
  programs.appimage = {

	enable = true;

	binfmt = true;

  }; 
  # ReGreet login greeter
  programs.regreet = {
    enable = true;
    theme.package = pkgs.adw-gtk3;
    iconTheme.package = pkgs.papirus-icon-theme;
    font.package = pkgs.inter;
    settings = lib.mkForce ../dots/regreet/config.toml;
    extraCss = ../dots/regreet/regreet.css;
  };

  # Home Manager system-wide settings
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.sharedModules = [ ./home.nix ];

  system.stateVersion = "25.11";
}
