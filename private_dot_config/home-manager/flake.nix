{
  description = "User packages on Fedora workstations";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Deliberately no nixpkgs.follows: overriding it changes every store path
    # and misses the prebuilt packages in cache.numtide.com.
    llm-agents.url = "github:numtide/llm-agents.nix";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      llm-agents,
      ...
    }:
    let
      system = "x86_64-linux";
      inherit (nixpkgs) lib;

      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfreePredicate =
          pkg:
          builtins.elem (lib.getName pkg) [
            "vivaldi"
            "widevine-cdm"
          ];
      };

      # Attribute names match what `home-manager switch` looks up by default.
      mkHome = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs.llmAgents = llm-agents.packages.${system};
        modules = [ ./home.nix ];
      };
    in
    {
      homeConfigurations."gorschu@apollo" = mkHome;
    };
}
