{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs-ruby = {
      url = "github:bobvanderlinden/nixpkgs-ruby";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-utils.follows = "flake-utils";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-ruby,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ nixpkgs-ruby.overlays.default ];
        };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            pkgs."ruby-3.3"
            pkg-config
            sqlite
            mysql80
            openssl
            zstd
            postgresql
            libyaml
          ];

          env.BUNDLE_FORCE_RUBY_PLATFORM = "true";

          shellHook = ''
            export GEM_HOME="$PWD/tmp/gems"
            mkdir -p "$GEM_HOME"
            export PATH="$GEM_HOME/bin:$PATH"
          '';
        };
      }
    );
}
