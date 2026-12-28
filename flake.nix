{
  description = "Self-contained Neovim setup";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    numtide-tree-sitter-nix = {
      url = "github:numtide/tree-sitter-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    blink-cmp = {
      url = "github:Saghen/blink.cmp/v1.10.2";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      numtide-tree-sitter-nix,
      blink-cmp,
    }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forAllSystems = nixpkgs.lib.genAttrs systems;

      mkNeovim =
        system:
        let
          pkgs = import nixpkgs { inherit system; };

          appName = "nvim-flake";

          blink-cmp-plugin = blink-cmp.packages.${system}.blink-cmp;

          callLocal = pkgs.newScope {
            inherit pkgs appName system numtide-tree-sitter-nix blink-cmp-plugin;
          };

          binPaths = callLocal ./nix/binaries.nix { };

          treeSitter = callLocal ./nix/tree-sitter.nix { };

          pluginPaths = callLocal ./nix/plugins.nix { };

          configTree = pkgs.runCommand "nvim-config-tree" { } ''
            mkdir -p "$out/${appName}"
            cp ${./init.lua} "$out/${appName}/init.lua"
            cp -r ${./lua} "$out/${appName}/lua"
          '';

          configHome = pkgs.symlinkJoin {
            name = "nvim-config-home";
            paths = [
              configTree
              binPaths
              treeSitter.parsers
              treeSitter.queries
              pluginPaths
            ];
          };
        in
        pkgs.writeShellApplication {
          name = "nvim";
          runtimeInputs = with pkgs; [
            neovim

            git

            curl
            fd
            gnutar
            ripgrep
            tree-sitter
            ninja
          ];
          runtimeEnv = {
            NVIM_APPNAME = appName;
          };
          text = ''
            if [ -n "''${XDG_CONFIG_HOME:-}" ]; then
              export NVIM_ORIG_XDG_CONFIG_HOME="$XDG_CONFIG_HOME"
            fi
            export XDG_CONFIG_HOME=${configHome}
            exec ${pkgs.neovim}/bin/nvim "$@"
          '';
        };
    in
    {
      packages = forAllSystems (system: {
        default = mkNeovim system;
      });

      apps = forAllSystems (system: {
        default = {
          type = "app";
          program = "${self.packages.${system}.default}/bin/nvim";
        };
      });
    };
}
