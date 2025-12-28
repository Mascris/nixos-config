{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # --- BOOTLOADER ---
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # --- NETWORKING ---
  networking.hostName = "nixos-vm";
  networking.networkmanager.enable = true;

  # --- KEYBOARD (FIX FOR MOROCCO/AZERTY) ---
  console.keyMap = "fr";
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # --- USER ACCOUNT ---
  # NOTE: This creates a NEW user named 'admin'.
  # Your current 'mascris' user might lose sudo access if not listed here.
  users.users.admin = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    initialPassword = "123";
  };
  
  # KEEPING YOUR CURRENT USER SAFE (Optional but Recommended)
  users.users.mascris = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  # --- PACKAGES ---
  environment.systemPackages = with pkgs; [
    vim
    git
    wget
    neofetch
    vimPlugins.LazyVim
    firefox
    htop
    neovim
  ];
  
  # --- VM TOOLS & SSH ---
  services.qemuGuest.enable = true;
  services.openssh.enable = true;

  # --- VERSION ---
  system.stateVersion = "24.11";
}
