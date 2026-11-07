{
	description = "Sir Ardbot development flake";
	inputs = {
		nixpkgs.url = "github:marcusjang/nixos-config";
		flake-utils.url = "github:numtide/flake-utils";
	};
	outputs = { nixpkgs, flake-utils, ... }:
	flake-utils.lib.eachDefaultSystem (system: let
		pkgs = import nixpkgs { inherit system; };
	in {
		devShells = {
			default = pkgs.callPackage ./nix/devShell.nix { };
		};
	});
}
