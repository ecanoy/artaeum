{...}: {
  flake.homeModules.codex = {
    programs.codex = {
      enable = true;
      settings = {
        sandbox_mode = "read-only";
        approval_policy = "never";
      };
    };
  };
}
