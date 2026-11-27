# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page.

{ config, pkgs, lib, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Polkit
  security.polkit.enable = true;
 
  security.sudo.extraRules = [
  {
    users = [ "soeren" ];
    commands = [
      {
        command = "/run/current-system/sw/bin/tlp-profile";
        options = [ "NOPASSWD" ];
      }
    ];
  }
];


  # Waybar Powermanagement
  environment.etc."waybar/power-profile-status" = {
  mode = "0755";
  text = ''
    #!${pkgs.bash}/bin/bash

    profile=$(tlp-stat -s | awk -F' = ' '/TLP profile/ {print $2}' | cut -d/ -f1)

    case "$profile" in
      performance)
        text="󰓅 Performance"
        ;;
      balanced)
        text="󰾆 Balanced"
        ;;
      power-saver)
        text="󰌪 Power Saver"
        ;;
      *)
        text="󰾅 Unknown"
        ;;
    esac

    printf '{"text":"%s","tooltip":"Energieprofil: %s"}\n' "$text" "$profile"
  '';
};

environment.etc."waybar/power-profile-menu" = {
  mode = "0755";
  text = ''
    #!${pkgs.bash}/bin/bash

    choice=$(printf 'Balanced\nPerformance\nPower Saver\n' | fuzzel --dmenu --prompt='Energieprofil: ')

    case "$choice" in
      Balanced)
        profile="balanced"
        ;;
      Performance)
        profile="performance"
        ;;
      "Power Saver")
        profile="power-saver"
        ;;
      *)
        exit 0
        ;;
    esac

    /run/wrappers/bin/sudo -n /run/current-system/sw/bin/tlp-profile "$profile"
  '';
};
   
  # Networking & Firewall
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  networking.firewall = {
    enable = false;
    allowedUDPPorts = [ 51820 ];
  };

  # Bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;

  # Nix Settings
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;

  # Timezone & Locale
  time.timeZone = "Europe/Berlin";
  i18n.defaultLocale = "de_DE.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  # Netzwerkdrucker erkennen
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
  
  # Keymaps
  services.xserver.xkb = {
    layout = "de";
    variant = "";
  };
  console.keyMap = "de";

  programs.bash.interactiveShellInit = ''
  fastfetch
  fortune | cowsay -f tux | lolcat
  '';

  # Desktop Environment & Display Manager (KDE Plasma & Niri)
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
  services.displayManager.defaultSession = lib.mkForce "niri";

  programs.niri.enable = true;

  # Cargo PATH
  environment.sessionVariables.PATH = [
    "$HOME/.cargo/bin"
  ];

  # Sound (Pipewire)
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Printing
  services.printing.enable = true;

  # Partition Manager
  programs.partition-manager.enable = true;

  # Power Management (TLP & Thermald)
  services.power-profiles-daemon.enable = false;
  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
      INTEL_TURBO_BOOST_ON_AC = 1;
      INTEL_TURBO_BOOST_ON_BAT = 0;
    };
  };
  powerManagement.powertop.enable = false;
  services.thermald.enable = true;

  # Docker & Docker Compose
  virtualisation.docker = {
    enable = true;
    autoPrune.enable = true;
  };

  # User Configuration
  users.users."soeren" = {
    isNormalUser = true;
    description = "Sören Eckhardt";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
      kdePackages.kate
      signal-desktop
    ];
  };

  # Programs
  programs.firefox.enable = true;

  # System Packages
  environment.systemPackages = with pkgs; [
    vim
    wget
    obsidian
    emacs-pgtk
    powertop
    xournalpp
    git
    gnome-console
    quickshell
    fuzzel
    mako
    swayidle
    matugen
    dotnet-sdk_8
    docker-compose
    claude-code
    nodejs
    (texlive.combine {
    inherit (texlive) scheme-medium standalone;
    })
    jdk17
    kicad
    openssh
    wireguard-tools

    # Python
    python3
    python3Packages.pip

    # Rust
    rustc
    cargo
    rustfmt
    clippy

    # C / C++
    gcc
    clang
    gdb
    cmake
    gnumake
    ninja

    # Go
    go

    # Entwicklerwerkzeuge
    pkg-config
    openssl
    openssl.dev
    logisim-evolution
    usbutils
    nixfmt
    clang-tools
    rust-analyzer
    shellcheck
    python3Packages.pytest
    pyright
    typescript-language-server
    vscode-langservers-extracted
    nodejs

    # Editor / Terminal
    helix

    # Bluetooth
    bluez
    blueman

    # Office
    libreoffice-qt
    hunspell
    hunspellDicts.de_DE
    hyphenDicts.de_DE

    # Fun
    fastfetch
    asciiquarium
    sl
    genact
    cbonsai
    cowsay
    fortune
    lolcat
    hollywood
    tty-clock
    nyancat
    bb

    # Niri Rice
    waybar
    foot
    swaybg
    brightnessctl
    libnotify
    pkgs.pavucontrol
    pkgs.grim
    pkgs.slurp
    pkgs.copyq
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.nerd-fonts.symbols-only
    pkgs.fd
    ripgrep
    nixfmt
    graphviz
    lm_sensors
    swaylock

    # PDF Werkzeuge
    zathura
    poppler-utils

    (pkgs.writeShellScriptBin "tlp-profile" ''
  case "''${1:-}" in
    performance|balanced|power-saver)
      exec ${pkgs.tlp}/bin/tlp "$1"
      ;;
    *)
      echo "Ungültiges Energieprofil" >&2
      exit 2
      ;;
  esac
'')
 
  ];
    fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    font-awesome
];
    systemd.user.services.battery-monitor = {
  description = "ThinkPad battery monitor";

  wantedBy = [ "default.target" ];

  serviceConfig = {
    Type = "simple";
    Restart = "always";
    RestartSec = 10;
    ExecStart = pkgs.writeShellScript "battery-monitor" ''
      STATE="$HOME/.local/state/battery-monitor"
      mkdir -p "$(dirname "$STATE")"

      while true; do
        INFO=$(${pkgs.upower}/bin/upower -i /org/freedesktop/UPower/devices/battery_BAT0)

        STATUS=$(echo "$INFO" | ${pkgs.gawk}/bin/awk '/state:/ {print $2}')
        LEVEL=$(echo "$INFO" | ${pkgs.gawk}/bin/awk '/percentage:/ {gsub("%","",$2); print $2}')

        if [ "$STATUS" = "charging" ] || [ "$STATUS" = "fully-charged" ]; then
          rm -f "$STATE"

        elif [ "$STATUS" = "discharging" ]; then
          PREVIOUS=$(cat "$STATE" 2>/dev/null || echo 0)

          if [ "$LEVEL" -le 10 ] && [ "$PREVIOUS" -lt 10 ]; then
            ${pkgs.libnotify}/bin/notify-send -u critical "Akku kritisch!" "Nur noch $LEVEL % Akku."
            echo 10 > "$STATE"

          elif [ "$LEVEL" -le 20 ] && [ "$PREVIOUS" -lt 20 ]; then
            ${pkgs.libnotify}/bin/notify-send -u normal "Akku wird knapp" "Noch $LEVEL % Akku."
            echo 20 > "$STATE"
          fi
        fi

        sleep 120
      done
    '';
  };
};
  
  security.polkit.extraConfig = ''
  polkit.addRule(function(action, subject) {
    if (
      action.id == "org.freedesktop.policykit.exec" &&
      action.lookup("program") == "/run/current-system/sw/bin/tlp-profile" &&
      subject.user == "soeren" &&
      subject.local &&
      subject.active
    ) {
      return polkit.Result.YES;
    }
  });
'';

  services.logind = {
  lidSwitch = "suspend-then-hibernate";
  lidSwitchExternalPower = "suspend-then-hibernate";
  lidSwitchDocked = "ignore";
};

  systemd.sleep.settings.Sleep = {
  HibernateDelaySec = "1h";
  };   

  system.stateVersion = "26.05";

  swapDevices = [
  {
    device = "/var/lib/swapfile";
    size = 12 * 1024;
  }
];
  
  boot.resumeDevice = "/dev/disk/by-uuid/d6cabc20-03c1-4345-a5ff-d6d6eb1b7255";
 
  boot.kernelParams = [
  "resume_offset=27478016"
 ];

}

