# By Abdullah As-Sadeed

{
  pkgs,
  ...
}:
{
  _class = "nixos";

  config = {
    services.ollama = {
      enable = true;
      package = pkgs.ollama-cpu;

      syncModels = true;
      loadModels = [
        "jersobh/jeff-2b-decision:latest"
        "nemotron-3.5-bolt:e4b-q8_0"
      ];

      host = "0.0.0.0";
      port = 11434;

      openFirewall = true;
    };

    systemd.services.ollama.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start
    systemd.services.ollama-model-loader.wantedBy = pkgs.lib.mkForce [ ]; # No Automatic Start

    environment = {
      systemPackages = with pkgs; [
        llmfit
        newelle
      ];

      shellAliases = {
        start_ollama = "sudo systemctl start ollama.service ollama-model-loader.service";
        stop_ollama = "sudo systemctl stop ollama.service ollama-model-loader.service";
      };
    };
  };
}
