

{ config, pkgs, ... }:

{
  services.openssh.settings.AllowUsers = [ "raed" ]; #what users have ssh enabled
  networking.hostName = "raed";
  # Primary admin user
  users.users.raed = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "docker" ];
    openssh.authorizedKeys.keys = [
  #  " <add a public key here if you want to do ssh>   "
  #  " <another public key> "
  #  or alternatively setup ssh public keys the traditional way
  # by appending public key directly to ~/.ssh/authorized_keys
    ];
  };

  # Guest accounts (no "wheel" or "docker" so they stay unprivileged and isolated)
  users.users.guest1 = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" ];
    initialPassword = "123";
  };

  users.users.guest2 = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" ];
    initialPassword = "123";
  };

  # Enables your shared home-manager.sharedModules (./home.nix) for every listed user
  home-manager.users = {
    raed = {};
    guest1 = {};
    guest2 = {};
  };
}
