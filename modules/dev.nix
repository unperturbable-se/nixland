{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Core CLI & Dev
    vim
    git
    htop
    btop
    fastfetch
    tmux
    curl
    firejail
    jq
    oh-my-posh
    inetutils
    nodejs_26
    uv 
    rustc
    cargo
    go
    gcc
    python314
    cmake
    gnumake
    ninja

    vscodium
    zed-editor
  ];
}
