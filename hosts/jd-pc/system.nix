{
  config,
  lib,
  pkgs,
  ...
}: {
  # Living room light follows this PC's sleep/wake/boot/shutdown (modules/home-assistant-sleep.nix).
  services.haLightHooks.enable = true;

  # Chromium uses the Raphael iGPU as its GBM device while decoding/displaying on the
  # 7900 GRE. Since Mesa 26.3 importing those frames fails (gbm_bo_import), the GPU
  # process crashes 3x and the browser falls back to software rendering. Pin to the dGPU.
  # Mesa 26.2.6 was fine; try dropping this after future Mesa updates.
  nixpkgs.overlays = [
    (final: prev: let
      dgpuArgs = "--render-node-override=/dev/dri/by-path/pci-0000:03:00.0-render";
    in {
      brave = prev.brave.override {commandLineArgs = dgpuArgs;};
      google-chrome = prev.google-chrome.override {commandLineArgs = dgpuArgs;};
    })
  ];

  # Game stream host; pair with Moonlight on the TV via https://localhost:47990
  # Start on demand: systemctl --user start sunshine
  services.sunshine = {
    enable = true;
    autoStart = false;
    capSysAdmin = true; # KMS capture
    openFirewall = true;
  };

  networking.firewall = {
    allowedTCPPorts = [
      8080 # Calibre content server
      9090 # Calibre wireless device connection
    ];
    allowedUDPPorts = [
      54982 # Calibre wireless device discovery
    ];
  };

  boot = {
    tmp.cleanOnBoot = true;

    # Reboot after a captured kernel panic instead of remaining wedged.
    kernelParams = ["panic=30"];
    kernel.sysctl = {
      "kernel.hardlockup_panic" = 1;
      "kernel.panic_on_oops" = 1;
      "kernel.softlockup_panic" = 1;
    };

    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 10;
      };

      efi = {
        canTouchEfiVariables = true;
      };

      timeout = 5;
    };
  };

  # Reset a completely unresponsive system and retain useful health tooling.
  systemd.settings.Manager.RuntimeWatchdogSec = "1min";

  services.smartd.enable = true;

  environment.systemPackages = with pkgs; [
    nvme-cli
    smartmontools
  ];
}
