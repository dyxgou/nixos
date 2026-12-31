# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  lib,
  pkgs,
  ...
}:

{

  imports = [
    ./hardware-configuration.nix
    ./modules/limine
    ./modules/postgresql.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  networking.hostName = "platform";
  networking.networkmanager.enable = true;
  time.timeZone = "America/Bogota";

  # lang
  i18n.defaultLocale = "en_US.UTF-8";

  console = {
    font = "Lat2-Terminus16";
    keyMap = "us";
  };

  # have to set the password manually with passwd
  users.users.platform = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    neovim
    gnumake
    gcc
    binutils
    autoconf
    automake
    gnutar
    gawk
    gnused
    gnugrep
    rustup
    go
    bun
    git
    curl
    ncdu
    btop
    sbctl
    jq
    ripgrep
    dnsutils
  ];

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    openFirewall = false;
  };

  networking.nftables.enable = true;

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      80
      443
    ];
    extraInputRules = ''
      iifname "enp1s0" ip saddr 192.168.1.0/24 tcp dport 22 accept
    '';
  };

  system.stateVersion = "26.11"; # Dont change this manually
}
