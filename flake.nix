{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        
        fhs = pkgs.buildFHSEnv {
          name = "blockchain-ist-env";
          targetPkgs = pkgs: with pkgs; [
            jdk17
            maven
            protobuf
            grpc
            zlib
            glibc
          ];
          profile = ''
            export JAVA_HOME=${pkgs.jdk17.home}
            export PATH="${pkgs.jdk17}/bin:$PATH"
            export PROTOC=${pkgs.protobuf}/bin/protoc
          '';
          runScript = "bash"; 
        };
      in
      {
        devShells.default = fhs.env;
        formatter = pkgs.nixfmt-rfc-style;
      }
    );
}
