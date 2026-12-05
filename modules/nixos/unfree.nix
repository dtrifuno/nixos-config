{ lib, ... }:

{
  nixpkgs.config.allowUnfreePredicate =
    import ./unfree-predicate.nix { inherit lib; };
}
