_: {
  perSystem = { pkgs, ... }: {
    devShells.web = pkgs.mkShell.override { stdenv = pkgs.stdenvNoCC; } {
      packages = [
        pkgs.vscode-langservers-extracted
      ];

      shellHook = ''
        echo "Web development environment loaded!"
      '';
    };
  };
}
