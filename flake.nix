{
  description = "Caddy with certmagik-s3";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };

        caddy-s3 = pkgs.caddy.withPlugins {
          # plugins require a version number, this lib doesn't tag releases, so we just pulled the go pseudo version
          # https://github.com/NixOS/nixpkgs/blob/e3e32b642a31e6714ec1b712de8c91a3352ce7e1/pkgs/by-name/ca/caddy/plugins.nix#L44
          plugins = [ "github.com/ss098/certmagic-s3@v0.0.0-20240919074713-f227064b6744" ];
          hash = "uEAgpo97jpHh75Rm1xQHye+Q3BFaZrRUMEncwtCRxHs=";
        };
      in
      {
        packages.default = caddy-s3;
      }
    );
}
