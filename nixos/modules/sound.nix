{
  services.pulseaudio.enable = false;
  # commented due to deprecation
  # sound.enable = true;

  # rtkit is optional but recommended
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;

    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

    # If you want to use JACK applications, uncomment this
    jack.enable = true;
    extraConfig.pipewire-pulse."10-lock-mic-volume" = {
      "pulse.rules" = [
        {
          # ловит всех pulse-клиентов (client.api сервер проставляет сам)
          matches = [ { "client.api" = "pipewire-pulse"; } ];
          actions.quirks = [ "block-source-volume" ];
        }
        {
          # исключения: чем выставляешь громкость руками
          matches = [
            { "application.process.binary" = "~.*pavucontrol.*"; }
            { "application.process.binary" = "~.*pamixer.*"; }
            { "application.process.binary" = "~.*pactl.*"; }
          ];
          actions.quirks = [ ];
        }
      ];
    };
  };
}
