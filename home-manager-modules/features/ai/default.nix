{ lib, pkgs, config, ... }:

{
  options.features.ai = {
    opencode.enable = lib.mkEnableOption "opencode";
    codex.enable = lib.mkEnableOption "codex";
    omp.enable = lib.mkEnableOption "oh-my-pi";
  };

  config = {
    home.packages = with pkgs; []
    ++ lib.optionals config.features.ai.opencode.enable [ opencode ]
    ++ lib.optionals config.features.ai.codex.enable [ bubblewrap ]
    ++ lib.optionals config.features.ai.omp.enable [ omp ];

    programs.codex = {
      enable = config.features.ai.codex.enable;
    };
  };
}
