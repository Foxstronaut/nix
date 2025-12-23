# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

  let
    mosim-shortcut = pkgs.makeDesktopItem {
      name = "FRC-MoSimulator";
      desktopName = "FRC MoSim";
      exec = "steam-run /home/foxstronaut/Games/MoSimulatorV25.3.0-Linux/MoSimulatorV25.3.0-Linux/MoSimulatorV25.3.0.x86_64";
      icon = "/home/foxstronaut/Games/MoSimulatorV25.3.0-Linux/MoSimulatorV25.3.0-Linux/MoSimulatorV25.3.0_Data/Resources/UnityPlayer.png";
      categories = [ "Game" ];
    };

    nasa-shortcut = pkgs.makeDesktopItem {
      name = "NASA-APOD";
      desktopName = "APOD";
      # Updated path to the Scripts folder
      exec = "/bin/sh /home/foxstronaut/Scripts/NASA_APOD_BGRND.sh";
      icon = "applications-graphics"; 
      categories = [ "Utility" ];
    };
  in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  system.nixos.label = "OmeNix";

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "OmeNix"; 

  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Los_Angeles";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable COSMIC
  services.displayManager.cosmic-greeter.enable = true;
  services.desktopManager.cosmic.enable = true;
  services.system76-scheduler.enable = true;

  # Define a user account.
  users.users.foxstronaut = {
    isNormalUser = true;
    description = "Elliott Weston Ball";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      (vscode-with-extensions.override {
        vscode = vscodium;
        vscodeExtensions = with vscode-extensions; [
          bbenoist.nix
        ];
      })
    ];
  };

  nixpkgs.config.allowUnfree = true;  

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; 
    dedicatedServer.openFirewall = true; 
  };

  environment.systemPackages = with pkgs; [
    mosim-shortcut
    nasa-shortcut
    steam-run
    inetutils
    mediawriter
    protonvpn-gui
    firefox
    jq
    libsecret
    localsend
    gearlever
    git
    swaybg
    wget
  ];

  system.stateVersion = "25.11"; 

}