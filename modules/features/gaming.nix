{ self, inputs, ... }:
{

  flake.nixosModules.gaming =
    {
      config,
      pkgs,
      inputs,
      ...
    }:
    {

      #Steam
      programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
        extraCompatPackages = with pkgs; [
          proton-ge-bin
        ];
        extraPackages = with pkgs; [ winetricks ffmpeg icoextract ];
        protontricks.enable = true;
      };

      hardware.opentabletdriver = {
        enable = true;
        daemon.enable = true;
      };

      services.zerotierone = {
        enable = true;
      };

      environment.systemPackages = with pkgs; [
        #gaming
        gamescope
        desmume
        cemu
        ryubing
        protonup-qt
        protonplus
        opentabletdriver
        heroic-unwrapped
        prismlauncher
        dconf
        vulkan-tools
        vulkan-loader
        vulkan-validation-layers
        vkbasalt
        mangohud
        goverlay
        gamemode
      ];

    };

}
