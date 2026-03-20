# LarpOS Sound Configuration
# PipeWire because PulseAudio is so 2020
{ config, lib, pkgs, ... }:

{
  # Disable PulseAudio (we use PipeWire)
  services.pulseaudio.enable = false;

  # Enable PipeWire
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true; # for pro audio bloatware
    wireplumber.enable = true;
  };

  # Enable rtkit for real-time audio
  security.rtkit.enable = true;

  environment.systemPackages = with pkgs; [
    pavucontrol      # volume control
    qpwgraph         # PipeWire patchbay
    helvum           # another PipeWire patchbay
    easyeffects      # audio effects
    carla            # audio plugin host
    playerctl        # media player control
    pamixer          # CLI mixer
    pulsemixer       # TUI mixer
    brightnessctl    # screen brightness
  ];
}
