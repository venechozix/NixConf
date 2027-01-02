{ self, inputs, ... }:
{

  flake.nixosModules.nixpcPackages =
    {
      config,
      pkgs,
      inputs,
      ...
    }:
    {

      programs.obs-studio = {
        enable = true;
        enableVirtualCamera = true;
        plugins = with pkgs.obs-studio-plugins; [
          droidcam-obs
        ];
      };

      services.lact.enable = true;

      nixpkgs.overlays = [ inputs.helium-flake.overlays.default ];

      nixpkgs.config.permittedInsecurePackages = [
        "electron-41.10.6"
        "electron-41.10.7"
      ];

      services.xserver.excludePackages = [ pkgs.xterm ];

      environment.systemPackages = with pkgs; [

        #dev
        zed-editor-fhs
        android-tools
        libgccjit
        vim
        wget
        xclip
        bat
        tealdeer
        lua
        binutils
        gnumake
        glibc
        python313
        python314
        pyenv
        vscodium
        sane-backends
        #utils
        smartmontools
        e2fsprogs
        sshfs
        woeusb
        file
        libGL
        pince
        ntfs3g
        exfatprogs
        gparted
        exfat
        f3
        cmatrix

        fastfetch
        spotify
        keepassxc

        thunar

        ffmpeg

        teamspeak6-client
        zip
        unzip
        rar
        unrar
        p7zip
        pavucontrol

        droidcam
        openvpn3
        openvpn
        audacity
        helium
        kdePackages.dolphin
        winetricks
        gimp
        vlc
        openrgb-with-all-plugins
        moonlight-qt
        parsec-bin
        pear-desktop

        equibop

        volatility3
        bulk_extractor
        wireshark
        imhex

        strawberry

        brave

        openfortivpn

        inputs.limusic.packages."${stdenv.hostPlatform.system}".default

        inputs.nix-gaming.packages."${stdenv.hostPlatform.system}".osu-lazer-bin
        inputs.nix-gaming.packages."${stdenv.hostPlatform.system}".osu-stable

        inputs.zen-browser.packages."${stdenv.hostPlatform.system}".twilight
        qbittorrent
        koodo-reader
        obsidian
        wine64
        wine

      ];

    };

}
