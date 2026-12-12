{
  self,
  config,
  inputs,
  lib,
  pkgs,
  bikeshed,
  ...
}@args:
let
  lib' = bikeshed.lib;
in
{
  imports = [
    bikeshed.devenvModules.recommended
  ];

  profiles = lib'.importRec1 ./devenv args;

  packages = with pkgs; [
    fswatch
    jq
    gnumake
  ];

  languages.javascript = {
    enable = true;

    package = pkgs.nodejs_26;

    bun = {
      enable = true;
      package = pkgs.bun;
      install = {
        enable = true;
      };
    };
  };

  # https://devenv.sh/pre-commit-hooks/
  git-hooks.hooks.eslint = {
    enable = true;
    entry = "bunx eslint";
    files = "\\.(ts|js)$";
  };
  git-hooks.hooks.prettier = {
    enable = true;
    entry = "bunx prettier -w";
    files = "\\.(ts|js|json5?|ya?ml|md)$";
  };
}
