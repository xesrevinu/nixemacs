{
  description = "My personal Emacs configuration built with nix-doom-emacs-unstraightened";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nix-doom-emacs-unstraightened = {
      url = "github:marienz/nix-doom-emacs-unstraightened";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-parts.url = "github:hercules-ci/flake-parts";
    treefmt-nix.url = "github:numtide/treefmt-nix";
  };

  outputs =
    {
      nix-doom-emacs-unstraightened,
      flake-parts,
      ...
    }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.treefmt-nix.flakeModule
      ];

      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      perSystem =
        {
          config,
          pkgs,
          system,
          ...
        }:
        let
          pkgs-with-doom = pkgs.extend nix-doom-emacs-unstraightened.overlays.default;
          doom-emacs = pkgs-with-doom.doomEmacs {
            doomDir = ./config;
            doomLocalDir = "~/.local/share/nix-doom";
            experimentalFetchTree = true;
            extraPackages = epkgs: with epkgs; pkgs.lib.optionals pkgs.stdenv.isLinux [
              vterm
            ];
          };
        in
        {
          devShells.default = pkgs.mkShell {
            name = "nixemacs";
            inputsFrom = [ config.treefmt.build.devShell ];
            buildInputs = with pkgs; [
              # Additional development tools
              git
            ];
          };

          packages = {
            # Lets you run `nix run .` to start doom emacs
            default = doom-emacs;
          };

          treefmt = {
            projectRootFile = "flake.nix";

            programs.deadnix.enable = true;
            programs.jsonfmt.enable = true;
            programs.mdformat.enable = true;
            programs.nixfmt.enable = true;
            programs.shellcheck.enable = true;
            programs.shfmt.enable = true;
            programs.statix.enable = true;

            settings.formatter = {
              yaml =
                let
                  settingsFormat = pkgs.formats.yaml { };
                  conf = settingsFormat.generate "yamlfmt-conf" {
                    formatter = {
                      include_document_start = true;
                      retain_line_breaks = true;
                    };
                  };
                in
                {
                  command = "sh";
                  options = [
                    "-eucx"
                    ''
                      ${pkgs.lib.getExe pkgs.yamlfmt} --conf ${conf} "$@"
                    ''
                  ];
                  includes = [
                    "*.yml"
                    "*.yaml"
                  ];
                };
            };
          };
        };
    };
}
