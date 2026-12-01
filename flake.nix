{
  description = "OCaml development environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    go-task = {
      url = "https://github.com/go-task/task/releases/latest/download/task_linux_amd64.tar.gz";
      flake = false;
    };
  };

  outputs =
    { nixpkgs, go-task, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      task = pkgs.stdenvNoCC.mkDerivation {
        name = "task";
        src = go-task;
        installPhase = ''
          mkdir -p $out/bin
          install -m755 task $out/bin/task
        '';
      };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          opam
          task
          yaml-language-server
          codebook
          markdownlint-cli2
        ];
        buildInputs = with pkgs; [
          pkg-config
          libunwind
        ];
      };
    };
}
